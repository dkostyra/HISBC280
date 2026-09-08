// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-14  AnMa    200189351   Übersetzung Konten bei Projekten, die mit 2* beginnen

xmlport 50008 "HISImport TE Accounting HLG"
{
    Caption = 'Import Travel Expense Accounting Data';
    Direction = Import;
    FieldSeparator = ';';
    Format = VariableText;
    RecordSeparator = '<CR><LF>';
    TextEncoding = WINDOWS;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            MinOccurs = Zero;
            tableelement(GenJournalLine; "Gen. Journal Line")
            {
                XmlName = 'GenJournalLine';
                fieldelement(PostingDate; GenJournalLine."Posting Date") { }
                textelement(doctypeinput)
                {
                    XmlName = 'DocType';

                    trigger OnAfterAssignVariable()
                    begin
                        case doctypeinput of
                            'Rechnung':

                                GenJournalLine."Document Type" := GenJournalLine."Document Type"::Invoice;
                        end;
                    end;
                }
                textelement(tympe)
                {
                    XmlName = 'empty';
                }
                fieldelement(DocDate; GenJournalLine."Document Date") { }
                fieldelement(DocNo; GenJournalLine."Document No.")
                {
                    trigger OnAfterAssignField()
                    begin
                        GenJournalLine."External Document No." := 'HRWORKS-' + GenJournalLine."Document No.";
                    end;
                }
                textelement(accounttypeinput)
                {
                    XmlName = 'AccountType';

                    trigger OnAfterAssignVariable()
                    begin
                        case accounttypeinput of
                            'Kreditor':

                                GenJournalLine."Account Type" := GenJournalLine."Account Type"::Vendor;
                        end;
                    end;
                }
                /*fieldelement(CostObject; GenJournalLine."Shortcut Dimension 2 Code")
                {
                    FieldValidate = Yes;
                }
                */
                fieldelement(AccountNo; GenJournalLine."Account No.")
                {
                }
                fieldelement(Description; GenJournalLine.Description) { }
                textelement(costcentercode)
                {
                    XmlName = 'CostCenter';

                    trigger OnAfterAssignVariable()
                    begin
                        CheckCostCenter(costcentercode);
                    end;
                }
                fieldelement(AmountLCY; GenJournalLine."Amount (LCY)") { }
                fieldelement(AmountLCY2; GenJournalLine."Amount (LCY)") { }
                textelement(emptyline2)
                {
                    XmlName = 'EmptyLine2';
                }
                fieldelement(EmptyLine3; GenJournalLine."VAT Bus. Posting Group") { }
                fieldelement(GenProdPostGroup; GenJournalLine."VAT Prod. Posting Group") { }
                fieldelement(CostObject; GenJournalLine."Shortcut Dimension 2 Code")
                {
                    FieldValidate = Yes;
                    // Start HIS Ticket#200189351
                    trigger OnAfterAssignField()
                    var
                        OldVatBusPostGrp: Code[20];
                        OldVatProdPostGrp: Code[20];
                        OldShortCutDim2: Code[20];
                    begin
                        if GenJournalLine."Account Type" = GenJournalLine."Account Type"::"G/L Account" then
                            if CopyStr(GenJournalLine."Shortcut Dimension 2 Code", 1, 1) = '2' then begin
                                OldVatBusPostGrp := GenJournalLine."VAT Bus. Posting Group";
                                OldVatProdPostGrp := GenJournalLine."VAT Prod. Posting Group";
                                OldShortCutDim2 := GenJournalLine."Shortcut Dimension 2 Code";

                                // Vorgegebenes Mapping von Konten bei Projekten, die mit 2 beginnen
                                case GenJournalLine."Account No." of
                                    '6496', '6530', '6595', '6600', '6663':
                                        GenJournalLine.Validate(GenJournalLine."Account No.", '5964');
                                    '6661':
                                        GenJournalLine.Validate(GenJournalLine."Account No.", '5963');
                                    '6664':
                                        GenJournalLine.Validate(GenJournalLine."Account No.", '5962');
                                    '6650', '6665':
                                        GenJournalLine.Validate(GenJournalLine."Account No.", '5960');
                                end;
                                GenJournalLine.Validate("VAT Bus. Posting Group", OldVatBusPostGrp);
                                GenJournalLine.Validate("VAT Prod. Posting Group", OldVatProdPostGrp);
                                GenJournalLine.Validate("Shortcut Dimension 2 Code", OldShortCutDim2);
                            end;
                    end;
                    // Stop HIS Ticket#200189351
                }
                textelement(emptyline4)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine4';
                }
                textelement(emptyline5)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine5';
                }
                textelement(emptyline6)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine6';
                }
                textelement(emptyline7)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine7';
                }
                textelement(emptyline8)
                {
                    MinOccurs = Zero;
                    XmlName = 'EmptyLine8';
                }
                textelement(correctioninput)
                {
                    XmlName = 'Correction';

                    trigger OnBeforePassVariable()
                    begin
                        GenJournalLine.Correction := correctioninput = 'Ja';
                    end;
                }

                trigger OnAfterInitRecord()
                begin
                    KFZCode := '';
                end;

                trigger OnBeforeInsertRecord()
                begin

                    GenJournalLine."Line No." := LineNo + 10000;
                    LineNo := GenJournalLine."Line No.";
                    GenJournalLine."Journal Template Name" := GenJnlTemplName;
                    GenJournalLine."Journal Batch Name" := GenJnlBatchName;
                end;
                // TODO HIS, ggf. Funktionalität auslagern: Check, if still necessary
                // --> Neues Modul einsetzbar? Import Datei gleich?
                trigger OnAfterInsertRecord()
                var
                    rBudgetLine: Record "KVSPSA Job Budget Line";
                    rPSPLine: Record KVSPSAJobPSPLine;
                    rWorkPackage: Record "KVSPSAWork Package";
                    GetActivityLoc: Codeunit "KVSPSAGet Activity Management";
                    DummyWorkTypeCode: Code[10];
                    DummyText: Text[100];
                begin
                    if GenJournalLine."Account Type" = GenJournalLine."Account Type"::"G/L Account" then
                        if GenJournalLine."Shortcut Dimension 2 Code" <> '' then begin
                            GenJournalLine.Validate("Job No.", GenJournalLine."Shortcut Dimension 2 Code");
                            GenJournalLine.Validate("Job Quantity", 1);
                            GenJournalLine."KVSPSAWork Package Code" := 'S RK SONSTIGE EK';
                            rWorkPackage.Get(GenJournalLine."KVSPSAWork Package Code");
                            rPSPLine.SetRange("Job No.", GenJournalLine."Job No.");
                            rPSPLine.SetRange(Type, rPSPLine.Type::"Work Package");
                            rPSPLine.SetRange("No.", GenJournalLine."KVSPSAWork Package Code");
                            rPSPLine.SetRange(Active, true);
                            if rPSPLine.FindLast() then;
                            rBudgetLine.SetRange("Job No.", GenJournalLine."Job No.");
                            rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
                            rBudgetLine.SetRange(Type, rBudgetLine.Type::"G/L Account");
                            rBudgetLine.SetRange(Active, true);
                            if rBudgetLine.FindFirst() then;
                            GetActivityLoc.SetHideDialogForms(true);
                            GetActivityLoc.SetChosenRecords(rWorkPackage, rPSPLine, rBudgetLine);
                            GetActivityLoc.GetActivity(GenJournalLine."Job No.", '', GenJournalLine."KVSPSAWork Package Code", GenJournalLine."KVSPSAPhase Code", GenJournalLine."KVSPSATask Code", GenJournalLine."KVSPSAStep Code", DummyText, KVSPSAActType::" ", DummyWorkTypeCode, GenJournalLine."KVSPSABudget Line No.", GenJournalLine."KVSPSATo-Do No.19", 3);
                            GenJournalLine.Validate("KVSPSAWork Package Code");
                            GenJournalLine.Modify();
                        end;

                    if KFZCode <> '' then begin
                        CheckCostCenter(KFZCode);
                        GenJournalLine.Modify();
                    end;
                end;
            }
        }
    }

    requestpage { }

    trigger OnPreXmlPort()
    begin
        GenJournalLine2.SetRange("Journal Template Name", GenJnlTemplName);
        GenJournalLine2.SetRange("Journal Batch Name", GenJnlBatchName);
        if GenJournalLine2.FindLast() then
            LineNo := GenJournalLine2."Line No."
        else
            LineNo := 0;
    end;

    var
        GenJournalLine2: Record "Gen. Journal Line";
        GenJnlBatchName: Code[10];
        GenJnlTemplName: Code[10];
        LineNo: Integer;
        KFZCode: Text[20];

    internal procedure SetGenJnlLineInfo(GenJnlTemplNamePar: Code[10]; GenJnlBatchNamePar: Code[10])
    begin
        GenJnlTemplName := GenJnlTemplNamePar;
        GenJnlBatchName := GenJnlBatchNamePar;
    end;

    local procedure CheckCostCenter(var pCostCenterCode: Text[20])
    var
        DimVal: Record "Dimension Value";
    begin
        if DimVal.Get('KFZ', pCostCenterCode) then begin
            KFZCode := pCostCenterCode;
            DimVal.CalcFields("HISJob No.", "HISJob Cost center");
            pCostCenterCode := '';
            GenJournalLine.Validate("Job No.", DimVal."HISJob No.");
            GenJournalLine.Validate("Shortcut Dimension 1 Code", DimVal."HISJob Cost center");
            GenJournalLine.Validate("KVSPSAWork Package Code", 'X-KOSTEN');
            GenJournalLine.Validate("Job Quantity", 1);
            GenJournalLine.Validate("HISShortcut Dimension 3 Code", DimVal.Code);
        end else begin
            GenJournalLine.Validate("Shortcut Dimension 1 Code", pCostCenterCode);
            KFZCode := '';
        end;
    end;
}
