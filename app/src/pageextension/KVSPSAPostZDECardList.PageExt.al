pageextension 50074 HISKVSPSAPostZDECardList extends "KVSPSAPost. ZDE-Card List"
{
    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        if UserSetup."KVSPSAOther Resources" and
           (UserSetup."HISCost Center Filter ZDE" <> '')
        then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Shortcut Dimension 1 Code", UserSetup."HISCost Center Filter ZDE");
            Rec.FilterGroup(0);
        end;
    end;
}