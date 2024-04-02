codeunit 50050 HISUserSetupResponsibilityMgt
{
    Permissions =
        tabledata "User Setup" = rm;
    internal procedure ChangeResponsibilty()
    var
        UserRC: Record 50044;
        UserRCList: Page 50086;
        UserSetup: Record 91;
        HISNoRespCentersMsg: Label 'No Responsibility Centers assigned to your user.';
    begin
        UserSetup.GET(USERID);
        UserRC.FILTERGROUP(2);
        UserRC.SETFILTER("User ID", USERID);
        UserRC.FILTERGROUP(0);
        IF not UserRC.FINDSET THEN begin
            MESSAGE(HISNoRespCentersMsg);
            exit;
        end;

        UserRCList.LOOKUPMODE(TRUE);
        UserRCList.SetEditable(FALSE);
        UserRCList.SETTABLEVIEW(UserRC);
        IF UserRCList.RUNMODAL = ACTION::LookupOK THEN BEGIN
            UserRCList.GETRECORD(UserRC);
            UserSetup."KVSPSAJobs Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup."Sales Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup."Purchase Resp. Ctr. Filter" := UserRC."Responsibility Center";
            UserSetup.MODIFY;
        END;
    end;
}