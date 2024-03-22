pageextension 50072 HISaWFTodoGrpXViewSubf extends "aWF - To-do Grp. X. View Subf"
{
    layout
    {
        addafter("Todo.""Employee Code""")
        {
            field(HISEmployeeName; HISTodo."Employee Name")
            {
                Caption = 'Employee Name';
                ApplicationArea = All;
                Editable = false;
                DrillDown = false;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        IF Rec.Type <> Rec.Type::"To-do Group" THEN
            IF HISTodo.GET(Rec.Code) then
                IF HISTodo."Employee Code" <> '' THEN
                    HISTodo.CALCFIELDS("Employee Name");
    end;

    trigger OnDeleteRecord(): Boolean
    var
        UserSetup: Record "User Setup";
    BEGIN
        UserSetup.GET(USERID);
        UserSetup.TestField("HISAllow aWF To-Do deletion", true);
    END;

    var
        HISTodo: Record "aWF - To-do";
}