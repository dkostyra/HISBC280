codeunit 50050 HISUserSetupResponsibilityMgt
{
    Permissions =
        tabledata "User Setup" = rm;
    internal procedure ChangeResponsibilty()
    var
        UserRC: Record "HISUser Responsibility";
        UserSetup: Record "User Setup";
        UserRCList: Page "HISUser Responsibilities";
        HISNoRespCentersMsg: Label 'No Responsibility Centers assigned to your user.';
    begin
        UserSetup.Get(UserId);
        UserRC.FilterGroup(2);
        UserRC.SetFilter("User ID", UserId);
        UserRC.FilterGroup(0);
        if not UserRC.FindSet() then begin
            Message(HISNoRespCentersMsg);
            exit;
        end;

        UserRCList.LookupMode(true);
        UserRCList.SetEditable(false);
        UserRCList.SetTableView(UserRC);
        if UserRCList.RunModal() = Action::LookupOK then begin
            UserRCList.GetRecord(UserRC);
            UserSetup."KVSPSAJobs Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup."Sales Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup."Purchase Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup.Modify();
        end;
    end;
}