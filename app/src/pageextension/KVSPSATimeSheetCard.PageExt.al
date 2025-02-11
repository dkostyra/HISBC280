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
        addlast(FactBoxes)
        {
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox)
            {
                ApplicationArea = All;
            }
            part(KVSDMSDocumentsLines; KVSDMSDocumentsFactbox)
            {
                ApplicationArea = All;
                Provider = TimeSheetLines;
                UpdatePropagation = Both;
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
    trigger OnAfterGetRecord()
    var
        CurrentTimeSheetLine: Record "Time Sheet Line";
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
        CurrPage.TimeSheetLines.Page.GetCurrRecord(CurrentTimeSheetLine);
        CurrPage.KVSDMSDocumentsLines.Page.SetSourceRecord(CurrentTimeSheetLine);
    end;
}
