codeunit 50122 "HISExt. PSA Job PSP-Header"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     922          change Blocked: Check User "Edit Job Sales correction"


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5026266, 'OnAfterValidateEvent', 'Blocked', false, false)]
    local procedure CheckUserPermissionOnAfterValidateBlocked(var Rec: Record "PSA Job PSP-Header"; var xRec: Record "PSA Job PSP-Header"; CurrFieldNo: Integer)
    var
        JobLoc: Record Job;
        UserSetupLoc: Record "User Setup";
    begin
        if JobLoc.Get(Rec."Job No.") and JobLoc."Closing Invoice created" then begin
            UserSetupLoc.Get(UserId);
            UserSetupLoc.TestField("Edit Job Sales Correction", true);
        end;
    end;
}

