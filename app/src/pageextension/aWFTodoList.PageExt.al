pageextension 50620 "HISaWF - To-do List" extends "aWF - To-do List"
{
    trigger OnDeleteRecord(): Boolean
    var
        UserSetup: Record "User Setup";
    BEGIN
        UserSetup.GET(USERID);
        UserSetup.TestField("HISAllow aWF To-Do deletion", true);
    END;
}
