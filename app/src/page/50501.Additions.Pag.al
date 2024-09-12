page 50501 HISAdditions
{
    ApplicationArea = All;
    Caption = 'Additions';
    PageType = List;
    SourceTable = HISAddition;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Level; Rec.Level) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Rates)
            {
                Caption = 'Rates';
                Image = SetupLines;
                RunObject = page HISAdditionRates;
                RunPageLink = AdditionCode = field(Code);
                RunPageView = sorting(AdditionCode, GeneralProductPostingGroup, StartingDate);
            }
        }
        area(Processing)
        {
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                RunObject = report HISUpdateAddition;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                actionref(Rates_Promoted; Rates)
                {
                }
            }
            group(Category_Process)
            {
                actionref("Update Additions_Promoted"; "Update Additions")
                {
                }
            }
        }
    }
}
