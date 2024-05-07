pageextension 50195 HISKVSPSATimeSheetCard extends KVSPSATimeSheetCard
{
    layout
    {
        addafter("Resource No.")
        {
            field("HISResource Name"; Rec."Resource Name")
            {
                ApplicationArea = All;
                Caption = 'Ressourcenname';
                Editable = false;
            }
        }
    }
    actions
    {
        addlast("F&unctions")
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
                        HISTimeSheetTravelExpensesMgt: Codeunit HISTimeSheetTravelExpensesMgt;
                    begin
                        HISTimeSheetTravelExpensesMgt.CreateAndOpenTEAccount(Rec);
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
        addlast(Promoted)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                actionref(HISCreateTEAccountPromoted; HISCreateTEAccount) { }
                actionref(HISStartEmpPlanningPromotedM; HISStartEmpPlanning) { }
            }
        }
    }
}
