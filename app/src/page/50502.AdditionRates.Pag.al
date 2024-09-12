page 50502 HISAdditionRates
{
    ApplicationArea = All;
    Caption = 'Addition Rates';
    PageType = List;
    SourceTable = HISAdditionRate;
    SourceTableView = where(JobNo = filter(''));
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                ShowCaption = false;
                field(ResponsibilityCenter; Rec.ResponsibilityCenter) { }
                field(AdditionCode; Rec.AdditionCode) { }
                field(GeneralProductPostingGroup; Rec.GeneralProductPostingGroup) { }
                field(StartingDate; Rec.StartingDate) { }
                field(EndingDate; Rec.EndingDate) { }
                field(AdditionPercentage; Rec.AdditionPercentage) { }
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
            group(Category_Process)
            {
                actionref("Update Additions_Promoted"; "Update Additions")
                {
                }
            }
        }
    }
}
