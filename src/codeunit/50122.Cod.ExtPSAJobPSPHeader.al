codeunit 50122 "HISExt. PSA Job PSP-Header"
{
    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPHeader, 'OnAfterValidateEvent', 'Blocked', false, false)]
    local procedure CheckUserPermissionOnAfterValidateBlocked(var Rec: Record KVSPSAJobPSPHeader; var xRec: Record KVSPSAJobPSPHeader; CurrFieldNo: Integer)
    var
        JobLoc: Record Job;
        UserSetupLoc: Record "User Setup";
    begin
        if JobLoc.Get(Rec."Job No.") and JobLoc."KVSPSAClosing Invoice created" then begin
            UserSetupLoc.Get(UserId);
            UserSetupLoc.TestField("HISEdit Job Sales Correction", true);
        end;
    end;
}
