pageextension 50527 HISpageextension50527 extends "CockpitReminderLogAdminList/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""CockpitReminderLogAdminList/TM"(Page 5056756)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""CockpitReminderLogAdminList/TM"(Page 5056756)".

    layout
    {
        modify("User No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(ProcessingType)
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(Recipient1EmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(Recipient2EmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(RecipientAutoCreateMessage)
        {
            ApplicationArea = All;
        }
        modify(SenderToFinishToDate)
        {
            ApplicationArea = All;
        }
        modify(SenderToFinishToTime)
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
        {
            ApplicationArea = All;
        }
        modify(PropertySubType)
        {
            ApplicationArea = All;
        }
        modify(PropertyPriority)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyDateCheck)
        {
            ApplicationArea = All;
        }
        modify(PropertyComment)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoNo)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateType)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDatePriority)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateCheck)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateYears)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateComment)
        {
            ApplicationArea = All;
        }
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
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
        GuApplServices.TMUserAccessCheck('P5056756');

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

