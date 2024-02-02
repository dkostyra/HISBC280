codeunit 50101 "HISExt. Sales Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-04  stw     272          new function GetFAPostingDim
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS445  2022-06-02  DAKO    HIS445       Keep Entry No. Planning Entry Info's.


    trigger OnRun()
    begin
    end;

    var
        DimensionManagement: Codeunit DimensionManagement;

    [EventSubscriber(ObjectType::Table, 37, 'OnBeforeInsertEvent', '', false, false)]
    local procedure GetFAPostingDimBeforeInsertSalesLine(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then begin
            exit;
        end;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure GetFAPostingDimAfterValidateNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec."No." = '' then begin
            exit;
        end;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnValidateTypeOnCopyFromTempSalesLine', '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        // HIS445.DAKO++
        // ToDo : Advance
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // HIS445.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 37, 'OnValidateNoOnCopyFromTempSalesLine', '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        // ToDo : Advance
        // HIS445.DAKO++
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // HIS445.DAKO--
    end;

    local procedure GetFAPostingDim(var SalesLineVar: Record "Sales Line")
    var
        FAPostingDimLoc: Record "HISFA Posting Type Dimensions";
    begin
        if SalesLineVar.Type = SalesLineVar.Type::"Fixed Asset" then
            FAPostingDimLoc.AssignFAPostingDim(FAPostingDimLoc."FA Posting Type"::Disposal,
              false, SalesLineVar."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(SalesLineVar."Dimension Set ID", SalesLineVar."Shortcut Dimension 1 Code", SalesLineVar."Shortcut Dimension 2 Code");
    end;
}

