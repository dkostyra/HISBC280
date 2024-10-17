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
        TimeSheetMgt: Codeunit "Time Sheet Management";
        JobName: Text[100];

    trigger OnAfterGetRecord()
    var
        Job: Record Job;
        ActivityCaption: Text[30];
        ActivitySubCaption: Text[30];
        ActivityID: Code[20];
        ActivitySubID: Code[20];
    begin

        TimeSheetMgt.GetActivityInfo(Rec, ActivityCaption, ActivityID, ActivitySubCaption, ActivitySubID);

        if Job.Get(ActivityID) then
            JobName := Job.Description
        else
            JobName := '';
    end;
}
