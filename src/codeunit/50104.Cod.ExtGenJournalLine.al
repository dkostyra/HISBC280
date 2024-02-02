codeunit 50104 "HISExt. Gen. Journal Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-05  stw      272          new function GetFAPostingTypeDim


    trigger OnRun()
    begin
    end;

    var
        DimensionManagement: Codeunit DimensionManagement;

    [EventSubscriber(ObjectType::Table, 81, 'OnBeforeInsertEvent', '', false, false)]
    local procedure GetFAPostingDimBeforeInsertGenJournalLine(var Rec: Record "Gen. Journal Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then begin
            exit;
        end;

        GetFAPostingTypeDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 81, 'OnAfterValidateEvent', 'Bal. Account No.', false, false)]
    local procedure GetFAPostingDimAfterValidateBalAccountNoInGenJournalLine(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
    begin
        GetFAPostingTypeDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 81, 'OnAfterValidateEvent', 'FA Posting Type', false, false)]
    local procedure GetFAPostingDimAfterValidateFAPostingTypeInGenJournalLine(var Rec: Record "Gen. Journal Line"; var xRec: Record "Gen. Journal Line"; CurrFieldNo: Integer)
    begin
        GetFAPostingTypeDim(Rec);
    end;

    local procedure GetFAPostingTypeDim(var GenJournalLineVar: Record "Gen. Journal Line")
    var
        FAPostingTypeDimensionsLoc: Record "HISFA Posting Type Dimensions";
    begin
        FAPostingTypeDimensionsLoc.AssignFAPostingDim(GenJournalLineVar."FA Posting Type", GenJournalLineVar."FA Reclassification Entry", GenJournalLineVar."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(GenJournalLineVar."Dimension Set ID", GenJournalLineVar."Shortcut Dimension 1 Code", GenJournalLineVar."Shortcut Dimension 2 Code");
    end;
}

