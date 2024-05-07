pageextension 50072 HISaWFTodoGrpXViewSubf extends "aWF - To-do Grp. X. View Subf"
{
    layout
    {
        addafter("Todo.""Employee Code""")
        {
            field(HISEmployeeName; HISTodo."Employee Name")
            {
                ApplicationArea = All;
                Caption = 'Employee Name';
                DrillDown = false;
                Editable = false;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Rec.Type <> Rec.Type::"To-do Group" then
            if HISTodo.Get(Rec.Code) then
                if HISTodo."Employee Code" <> '' then
                    HISTodo.CalcFields("Employee Name");
    end;

    trigger OnDeleteRecord(): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("HISAllow aWF To-Do deletion", true);
    end;

    var
        HISTodo: Record "aWF - To-do";
}