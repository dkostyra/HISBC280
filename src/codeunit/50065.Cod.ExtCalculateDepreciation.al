codeunit 50065 "HISExt. Calculate Depreciation"
{
    [EventSubscriber(ObjectType::Report, Report::"Calculate Depreciation", 'OnBeforeGenJnlLineInsert', '', false, false)]
    local procedure AssignFAPostingDimBeforeGenJnlLineInsert(var TempGenJournalLine: Record "Gen. Journal Line" temporary; var GenJournalLine: Record "Gen. Journal Line")
    var
        FAPostingTypeDimensions: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        FAPostingTypeDimensions.AssignFAPostingDim(GenJournalLine."FA Posting Type", false, GenJournalLine."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(GenJournalLine."Dimension Set ID", GenJournalLine."Shortcut Dimension 1 Code", GenJournalLine."Shortcut Dimension 2 Code");
    end;
}
