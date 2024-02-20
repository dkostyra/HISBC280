codeunit 50101 "HISExt. Sales Line"
{
    var
        DimensionManagement: Codeunit DimensionManagement;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure GetFAPostingDimBeforeInsertSalesLine(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure GetFAPostingDimAfterValidateNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec."No." = '' then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateTypeOnCopyFromTempSalesLine', '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        // HIS445.DAKO++
        // ToDo : Advance
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // HIS445.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateNoOnCopyFromTempSalesLine', '', false, false)]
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
