codeunit 50207 "HISSAP Incoming G/L Data Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     134         Created
    //                         134         added functionality for status = ignored


    trigger OnRun()
    var
        SAPGLDataBufferLoc: Record "SAP G/L Data Buffer";
    begin
        SAPGLDataBufferLoc.Reset;
        SAPGLDataBufferLoc.SetRange(Status, SAPGLDataBufferLoc.Status::Imported);
        SAPGLDataBufferLoc.SetRange("Line No.", 10000);
        if SAPGLDataBufferLoc.FindSet(false, false) then begin
            repeat
                TransferData(SAPGLDataBufferLoc."Transaction No.");
            until SAPGLDataBufferLoc.Next = 0;
        end;
    end;

    var
        C_ValuenotExistsErr: Label 'The value%1 of field %2 does not exist in table%3!';
        C_ValueExistErr: Label 'The value%1 of field %2 already exist in table%3!';
        C_AccUnitErr: Label 'The imported accounting unit %1 does not equal the value in %2.';
        C_PostingErr: Label 'Posting Error: %1';
        C_GenJnlLineFillErr: Label 'Error when filling the booklet sheet Line: %1';
        C_DeleteErrorLogConfirm: Label 'Should the existing errors be deleted? The data records cannot be transferred afterwards.';
        C_DataAlreadyTransferedErr: Label 'The record ist already transfered.';
        C_ErrorsFoundMsg: Label 'At least one incorrect data record was found for transaction %1. Transactions can only be transferred completely without errors.';

    [Scope('Internal')]
    procedure TransferData(IncGLDataNoPar: Code[10])
    var
        SAPGLDataBufferLoc: Record "SAP G/L Data Buffer";
        SAPGLDataBufferLoc2: Record "SAP G/L Data Buffer";
        SAPInterfaceSetupLoc: Record "SAP Interface Setup";
        UserSetupLoc: Record "User Setup";
        GenJournalLineLoc: Record "Gen. Journal Line";
    begin
        if IncGLDataNoPar = '' then begin
            exit;
        end;
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            exit;
        end;

        UserSetupLoc.Get(UserId);
        UserSetupLoc.TestField("SAP Interface Administrator", true);

        SAPGLDataBufferLoc.SetRange("Transaction No.", IncGLDataNoPar);
        if SAPGLDataBufferLoc.IsEmpty then begin
            exit;
        end;

        if not CheckGLData(IncGLDataNoPar) then begin
            exit;
        end;
        if SAPGLDataBufferLoc.FindSet(false, false) then begin
            SAPGLDataBufferLoc2.SetRange("Transaction No.", SAPGLDataBufferLoc."Transaction No.");
            SAPGLDataBufferLoc2.SetRange(Status, SAPGLDataBufferLoc2.Status::Error);
            if not SAPGLDataBufferLoc2.IsEmpty then begin
                Message(C_ErrorsFoundMsg, SAPGLDataBufferLoc."Transaction No.");
                exit;
            end;
            if SAPGLDataBufferLoc.Status = SAPGLDataBufferLoc.Status::Imported then begin
                FillGenJnlLine(SAPGLDataBufferLoc, GenJournalLineLoc);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure CheckGLData(IncGLDataNoPar: Code[10]): Boolean
    var
        SAPGLDataBufferLoc: Record "SAP G/L Data Buffer";
        SAPIncGLDataErrorLogLoc: Record "SAP Inc. G/L Data Error Log";
    begin
        if IncGLDataNoPar <> '' then begin
            SAPGLDataBufferLoc.SetRange("Transaction No.", IncGLDataNoPar);
            if SAPGLDataBufferLoc.IsEmpty then begin
                exit;
            end;
            SAPIncGLDataErrorLogLoc.SetRange("G/L Data Transaction No.", IncGLDataNoPar);
        end;
        if not SAPIncGLDataErrorLogLoc.IsEmpty then begin
            SAPIncGLDataErrorLogLoc.DeleteAll(false);
        end;
        SAPGLDataBufferLoc.SetFilter(Status, '%1|%2|%3', SAPGLDataBufferLoc.Status::Imported, SAPGLDataBufferLoc.Status::Error, SAPGLDataBufferLoc.Status::"Error in Transfer");
        if SAPGLDataBufferLoc.FindSet(false, false) then begin
            CheckGLDataTableRel(IncGLDataNoPar, SAPGLDataBufferLoc);
        end;
        exit(SAPGLDataBufferLoc.Status = SAPGLDataBufferLoc.Status::Imported);
    end;

    local procedure CheckGLDataTableRel(IncGLDataNoPar: Code[10]; var SAPGLDataBufferVar: Record "SAP G/L Data Buffer")
    var
        SAPInterfaceSetupLoc: Record "SAP Interface Setup";
        GLAccountLoc: Record "G/L Account";
        DimensionValueLoc: Record "Dimension Value";
        GLSetupLoc: Record "General Ledger Setup";
        ErrorsFound: Boolean;
    begin
        SAPInterfaceSetupLoc.Get;
        GLSetupLoc.Get;
        repeat
            GLAccountLoc.Reset;
            DimensionValueLoc.Reset;
            ErrorsFound := false;
            if SAPGLDataBufferVar."Accounting Unit" <> SAPInterfaceSetupLoc."Accounting Unit" then begin
                SetErrorMessage(SAPGLDataBufferVar, 0, SAPInterfaceSetupLoc.TableCaption);
                ErrorsFound := true;
            end;
            if not GLAccountLoc.Get(SAPGLDataBufferVar."G/L Account") then begin
                if SAPGLDataBufferVar."G/L Account" <> SAPInterfaceSetupLoc."Inc. G/L Acc. for TE Postings" then begin
                    SetErrorMessage(SAPGLDataBufferVar, 1, GLAccountLoc.TableCaption);
                    ErrorsFound := true;
                end;
            end;
            GLSetupLoc.Get;
            DimensionValueLoc.SetRange("Dimension Code", GLSetupLoc."Shortcut Dimension 1 Code");
            DimensionValueLoc.SetRange(Code, SAPGLDataBufferVar."Cost Center");
            if not DimensionValueLoc.FindFirst then;
            if ErrorsFound then begin
                SAPGLDataBufferVar.Status := SAPGLDataBufferVar.Status::Error;
                SAPGLDataBufferVar.Modify(false);
            end else begin
                SAPGLDataBufferVar.Status := SAPGLDataBufferVar.Status::Imported;
                SAPGLDataBufferVar.Modify(false);
            end;
        until SAPGLDataBufferVar.Next = 0;
    end;

    local procedure SetErrorMessage(var SAPGLDataBufferVar: Record "SAP G/L Data Buffer"; ErrorTypePar: Option "0","1","2","3"; TableNamePar: Text)
    var
        SAPIncGLDataErrorLogLoc: Record "SAP Inc. G/L Data Error Log";
        LineNoLoc: Integer;
    begin
        SAPIncGLDataErrorLogLoc.SetRange("G/L Data Transaction No.", SAPGLDataBufferVar."Transaction No.");
        SAPIncGLDataErrorLogLoc.SetRange("G/L Data Line No.", SAPGLDataBufferVar."Line No.");
        if SAPIncGLDataErrorLogLoc.FindLast then begin
            LineNoLoc := SAPIncGLDataErrorLogLoc."Line No." + 10000;
        end else begin
            LineNoLoc := 10000;
        end;
        SAPIncGLDataErrorLogLoc.Reset;
        SAPIncGLDataErrorLogLoc.Init;
        SAPIncGLDataErrorLogLoc."G/L Data Transaction No." := SAPGLDataBufferVar."Transaction No.";
        SAPIncGLDataErrorLogLoc."G/L Data Line No." := SAPGLDataBufferVar."Line No.";
        SAPIncGLDataErrorLogLoc."Line No." := LineNoLoc;
        case ErrorTypePar of
            0:
                begin
                    SAPIncGLDataErrorLogLoc.Description := StrSubstNo(C_AccUnitErr, SAPGLDataBufferVar."Accounting Unit", TableNamePar);
                end;
            1:
                begin
                    SAPIncGLDataErrorLogLoc.Description := StrSubstNo(C_ValuenotExistsErr, SAPGLDataBufferVar."G/L Account", SAPGLDataBufferVar.FieldCaption("G/L Account"), TableNamePar);
                end;
            2:
                begin
                    SAPIncGLDataErrorLogLoc.Description := StrSubstNo(C_ValuenotExistsErr, SAPGLDataBufferVar."Cost Center", SAPGLDataBufferVar.FieldCaption("Cost Center"), TableNamePar);
                end;
            3: // Error from function FillGenJnlLine
                begin
                    SAPIncGLDataErrorLogLoc.Description := StrSubstNo(C_GenJnlLineFillErr, TableNamePar);
                end;
            4: // Error from function PostGenJnlLine
                begin
                    SAPIncGLDataErrorLogLoc.Description := StrSubstNo(C_PostingErr, TableNamePar);
                end;
        end;
        SAPIncGLDataErrorLogLoc.Insert(false);
    end;

    local procedure FillGenJnlLine(var SAPGLDataBufferVar: Record "SAP G/L Data Buffer"; var GenJournalLineVar: Record "Gen. Journal Line")
    var
        SAPInterfaceSetupLoc: Record "SAP Interface Setup";
        GenJournalLineLoc: Record "Gen. Journal Line";
        DimensionValueLoc: Record "Dimension Value";
        GLSetupLoc: Record "General Ledger Setup";
        LineNoLoc: Integer;
    begin
        SAPInterfaceSetupLoc.Get;
        SAPInterfaceSetupLoc.TestField("G/L Data Import Jnl. Tmp. Name");
        SAPInterfaceSetupLoc.TestField("G/L Data Import Jnl. Batch");
        SAPInterfaceSetupLoc.TestField("Inc. G/L Acc. for TE Postings");
        SAPInterfaceSetupLoc.TestField("Clearing account for TE Post.");
        GLSetupLoc.Get;

        GenJournalLineLoc.Reset;
        GenJournalLineLoc.SetRange("Journal Template Name", SAPInterfaceSetupLoc."G/L Data Import Jnl. Tmp. Name");
        GenJournalLineLoc.SetRange("Journal Batch Name", SAPInterfaceSetupLoc."G/L Data Import Jnl. Batch");
        if GenJournalLineLoc.FindLast then begin
            LineNoLoc := GenJournalLineLoc."Line No." + 10000;
        end else begin
            LineNoLoc := 10000;
        end;
        repeat
            GenJournalLineVar.Init;
            GenJournalLineVar."Journal Template Name" := SAPInterfaceSetupLoc."G/L Data Import Jnl. Tmp. Name";
            GenJournalLineVar."Journal Batch Name" := SAPInterfaceSetupLoc."G/L Data Import Jnl. Batch";
            GenJournalLineVar."Line No." := LineNoLoc;
            GenJournalLineVar."Account Type" := GenJournalLineVar."Account Type"::"G/L Account";
            if SAPGLDataBufferVar."G/L Account" = SAPInterfaceSetupLoc."Inc. G/L Acc. for TE Postings" then begin
                GenJournalLineVar.Validate("Account No.", SAPInterfaceSetupLoc."Clearing account for TE Post.");
            end else begin
                GenJournalLineVar.Validate("Account No.", SAPGLDataBufferVar."G/L Account");
            end;
            GenJournalLineVar."Posting Date" := SAPGLDataBufferVar."Posting Date";
            GenJournalLineVar."Document Date" := SAPGLDataBufferVar."Document Date";
            GenJournalLineVar."Document No." := SAPGLDataBufferVar."Transaction No.";
            GenJournalLineVar.Description := SAPGLDataBufferVar."Posting Description";
            GenJournalLineVar.Validate("Currency Code", SAPGLDataBufferVar."Currency Code");
            GenJournalLineVar.Validate("Amount (LCY)", SAPGLDataBufferVar."Amount (LCY)");
            GenJournalLineVar."Source Code" := SAPInterfaceSetupLoc."SAP Source Code";
            DimensionValueLoc.SetRange("Dimension Code", GLSetupLoc."Shortcut Dimension 1 Code");
            DimensionValueLoc.SetRange(Code, SAPGLDataBufferVar."Cost Center");
            if DimensionValueLoc.FindFirst then begin
                GenJournalLineVar.Validate("Shortcut Dimension 1 Code", SAPGLDataBufferVar."Cost Center");
            end;
            if GenJournalLineVar.Insert(true) then begin
                SAPGLDataBufferVar.Status := SAPGLDataBufferVar.Status::"Transferred in General Journal";
            end else begin
                SetErrorMessage(SAPGLDataBufferVar, 3, GetLastErrorText);
                SAPGLDataBufferVar.Status := SAPGLDataBufferVar.Status::"Error in Transfer";
            end;
            SAPGLDataBufferVar.Modify(false);
            LineNoLoc += 10000;
        until SAPGLDataBufferVar.Next = 0;
    end;

    local procedure PostGenJnlLine(var GenJournalLineVar: Record "Gen. Journal Line"): Boolean
    var
        TempSAPGLDataBufferLoc: Record "SAP G/L Data Buffer" temporary;
    begin
        exit(CODEUNIT.Run(CODEUNIT::"Gen. Jnl.-Post Batch", GenJournalLineVar))
    end;

    [Scope('Internal')]
    procedure IgnoreErrorLog(var SAPGLDataBufferVar: Record "SAP G/L Data Buffer")
    var
        GLDataErrorLogLoc: Record "SAP Inc. G/L Data Error Log";
        SAPGLDataBufferLoc: Record "SAP G/L Data Buffer";
    begin
        if SAPGLDataBufferVar.Status = SAPGLDataBufferVar.Status::Error then begin
            GLDataErrorLogLoc.SetRange("G/L Data Transaction No.", SAPGLDataBufferVar."Transaction No.");
            if not GLDataErrorLogLoc.IsEmpty then begin
                if Confirm(C_DeleteErrorLogConfirm, false) then begin
                    GLDataErrorLogLoc.DeleteAll(false);
                    SAPGLDataBufferLoc.SetRange("Transaction No.", SAPGLDataBufferVar."Transaction No.");
                    SAPGLDataBufferLoc.SetRange("Line No.");
                    SAPGLDataBufferLoc.FindSet(false, false);
                    SAPGLDataBufferLoc.Status := SAPGLDataBufferLoc.Status::Ignored;
                    SAPGLDataBufferLoc.ModifyAll(Status, SAPGLDataBufferLoc.Status::Ignored, true);
                end;
            end;
        end;
    end;
}

