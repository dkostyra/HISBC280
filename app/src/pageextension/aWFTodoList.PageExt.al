pageextension 50620 HISaWFTodoList extends "aWF - To-do List"
{
    trigger OnDeleteRecord(): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("HISAllow aWF To-Do deletion", true);
    end;
}
