codeunit 50065 "HISExt. Calculate Depreciation"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     272          get FA Posting Type Dimension


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Report, 5692, 'OnBeforeGenJnlLineInsert', '', false, false)]
    local procedure AssignFAPostingDimBeforeGenJnlLineInsert(var TempGenJournalLine: Record "Gen. Journal Line" temporary; var GenJournalLine: Record "Gen. Journal Line")
    var
        FAPostingTypeDimensions: Record "FA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        FAPostingTypeDimensions.AssignFAPostingDim(GenJournalLine."FA Posting Type", false, GenJournalLine."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(GenJournalLine."Dimension Set ID", GenJournalLine."Shortcut Dimension 1 Code", GenJournalLine."Shortcut Dimension 2 Code");
    end;
}

