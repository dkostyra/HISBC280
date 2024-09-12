pageextension 50196 "HISKVSPSATime Sheet List PSA" extends "KVSPSATime Sheet List PSA"
{
    layout
    {
        addafter(ResourceNo)
        {
            field("HISResource Name"; Rec."Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
    actions
    {
        addafter(CreatenewTimeSheets)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;

                action(HISCreateTEAccount)
                {
                    ApplicationArea = All;
                    Caption = 'Create Travel Account';
                    Image = Travel;

                    trigger OnAction()
                    var
                        TimeSheetTravelExpensesMgt: Codeunit HISTimeSheetTravelExpensesMgt;
                    begin
                        TimeSheetTravelExpensesMgt.CreateAndOpenTEAccount(Rec);
                    end;
                }
                action(HISStartEmpPlanning)
                {
                    ApplicationArea = All;
                    Caption = 'Personal Planning';
                    Image = AbsenceCalendar;

                    trigger OnAction()
                    begin
                        Rec.StartPersPlanningT();
                    end;
                }
            }
        }
        addfirst(Category_Process)
        {
            actionref(HISCreateTEAccount_Promoted; HISCreateTEAccount)
            {
            }
            actionref(HISStartEmpPlanning_Promoted; HISStartEmpPlanning)
            {
            }
        }
    }
}
