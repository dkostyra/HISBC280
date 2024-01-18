codeunit 50111 "HISExt. Advance Planning Entry"
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 67420, 'OnAfterValidateEvent', 'Milestone Passed', false, false)]
    local procedure FillMileStoneInfoFieldsAfterValidateMilestonePassed(var Rec: Record "Advance Planning Entry"; var xRec: Record "Advance Planning Entry"; CurrFieldNo: Integer)
    begin
        // HIS126.DAKO++
        Rec."Milestone Date" := Today;
        Rec."Milestone UserID" := UserId;
        // HIS126.DAKO--
    end;
}

