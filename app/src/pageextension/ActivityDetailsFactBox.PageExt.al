pageextension 50105 "HISActivity Details FactBox" extends "Activity Details FactBox"
{
    layout
    {
        addafter(ActivitySubID)
        {
            field(HISJobName; JobName)
            {
                ApplicationArea = All;
                Caption = 'Job Description';
            }
        }
    }

    var
        JobName: Text[100];
        TimeSheetMgt: Codeunit "Time Sheet Management";

    trigger OnAfterGetRecord()
    var
        ActivityCaption: Text[30];
        ActivitySubCaption: Text;
        ActivityID: Code[20];
        ActivitySubID: Code[20];
        Job: Record Job;
    begin

        TimeSheetMgt.GetActivityInfo(Rec, ActivityCaption, ActivityID, ActivitySubCaption, ActivitySubID);

        if Job.Get(ActivityID) then
            JobName := Job.Description
        else
            JobName := '';
    end;
}
