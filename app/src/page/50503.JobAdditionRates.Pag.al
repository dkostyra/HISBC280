page 50503 HISJobAdditionRates
{
    ApplicationArea = All;
    Caption = 'Job Addition Rates';
    PageType = List;
    SourceTable = HISAdditionRate;
    SourceTableView = where(JobNo = filter(<> ''));
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                ShowCaption = false;
                field(JobNo; Rec.JobNo)
                {
                    Editable = false;
                }
                field(ResponsibilityCenter; Rec.ResponsibilityCenter)
                {
                    Editable = false;
                    Visible = false;
                }
                field(AdditionCode; Rec.AdditionCode) { }
                field(WorkPackageCode; Rec.WorkPackageCode) { }
                field(GeneralProductPostingGroup; Rec.GeneralProductPostingGroup) { }
                field(StartingDate; Rec.StartingDate) { }
                field(EndingDate; Rec.EndingDate) { }
                field(AdditionPercentage; Rec.AdditionPercentage) { }
                field(DefaultAdditionPercentage; Rec.DefaultAdditionPercentage) { }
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
            action(CreateJobSpecLines)
            {
                Caption = 'Create Job Specific Additions';
                Image = SuggestLines;

                trigger OnAction()
                var
                    AdditionManagement: Codeunit HISAdditionManagement;
                begin
                    AdditionManagement.InsertJobSpecificRates(Rec.JobNo);
                end;
            }
            action(UpdateAdditions)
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
                Caption = 'Category_New';
                actionref(CreateJobSpecLines_Promoted; CreateJobSpecLines) { }
            }
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(UpdateAdditions_Promoted; UpdateAdditions) { }
            }
        }
    }

    trigger OnOpenPage()
    var
        JobNoCodeFilter: Text;
    begin
        JobNoCodeFilter := Rec.GetFilter(JobNo);
        Rec.FilterGroup(2);
        Rec.SetFilter(JobNo, JobNoCodeFilter);
        Rec.FilterGroup(0);
    end;
}
