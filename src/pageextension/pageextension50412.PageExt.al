pageextension 50412 HISpageextension50412 extends "EmployeeComplaintList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""EmployeeComplaintList/TM"(Page 5056368)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeComplaintList/TM"(Page 5056368)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeComplaintList/TM"(Page 5056368)".

    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(FiledByEmplNo)
        {
            ApplicationArea = All;
        }
        modify(FiledByEmplName)
        {
            ApplicationArea = All;
        }
        modify(WitnessedByEmplNo1)
        {
            ApplicationArea = All;
        }
        modify(WitnessedByEmplName1)
        {
            ApplicationArea = All;
        }
        modify(WitnessedByEmplNo2)
        {
            ApplicationArea = All;
        }
        modify(WitnessedByEmplName2)
        {
            ApplicationArea = All;
        }
        modify(ReportedToEmplNo)
        {
            ApplicationArea = All;
        }
        modify(ReportedToEmplName)
        {
            ApplicationArea = All;
        }
        modify(EntryDate)
        {
            ApplicationArea = All;
        }
        modify(ProcessingDate)
        {
            ApplicationArea = All;
        }
        modify(TerminationDate)
        {
            ApplicationArea = All;
        }
        modify(IssueNo)
        {
            ApplicationArea = All;
        }
        modify(IssueLineNo)
        {
            ApplicationArea = All;
        }
        modify(IssueDescr)
        {
            ApplicationArea = All;
        }
        modify(MeasureNo)
        {
            ApplicationArea = All;
        }
        modify(MeasureLineNo)
        {
            ApplicationArea = All;
        }
        modify(MeasureDescr)
        {
            ApplicationArea = All;
        }
        modify(ConsequenceNo)
        {
            ApplicationArea = All;
        }
        modify(ConsequenceLineNo)
        {
            ApplicationArea = All;
        }
        modify(ConsequenceDescr)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056368');

        GrSetupTM.Get('1');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        GrSetupTM.Get('1');
        */
        //end;
}

