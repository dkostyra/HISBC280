pageextension 50105 HISpageextension50105 extends "Activity Details FactBox"
{
    layout
    {
        addafter(ActivitySubID)
        {
            field(HISJobName; JobName)
            {
                Caption = 'Job Description';
            }
        }
    }

    var
        Job: Record Job;

    var
        JobName: Text[100];


        //Unsupported feature: Code Insertion (VariableCollection) on "OnAfterGetRecord".

        //trigger (Variable: Job)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TimeSheetMgt.GetActivityInfo(Rec,ActivityCaption,ActivitiID,ActivitySubCaption,ActivitySubID);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TimeSheetMgt.GetActivityInfo(Rec,ActivityCaption,ActivitiID,ActivitySubCaption,ActivitySubID);
        // HIS.DAKO++
        if Job.Get(ActivitiID) then
          JobName := Job.Description
        else
          JobName := '';
        // HIS.DAKO--
        */
        //end;
}

