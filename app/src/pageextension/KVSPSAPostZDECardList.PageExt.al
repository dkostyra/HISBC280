pageextension 50074 HISKVSPSAPostZDECardList extends "KVSPSAPost. ZDE-Card List"
{
    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.GET(USERID);
        IF UserSetup."KVSPSAOther Resources" AND
           (UserSetup."HISCost Center Filter ZDE" <> '')
        THEN BEGIN
            Rec.FILTERGROUP(2);
            Rec.SETFILTER("Shortcut Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
            Rec.FILTERGROUP(0);
        END;
    end;
}