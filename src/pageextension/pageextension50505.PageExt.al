pageextension 50505 HISpageextension50505 extends "CockpitControlList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""CockpitControlList/TM"(Page 5056734)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""CockpitControlList/TM"(Page 5056734)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""CockpitControlList/TM"(Page 5056734)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify(Description2)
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
        modify(PropertyProcessing)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll)
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr)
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
        modify(CockpitToDoNo)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoDescr)
        {
            ApplicationArea = All;
        }
        modify(IndividualDateYearlyChecked)
        {
            ApplicationArea = All;
        }
        modify(Recipient1EmployeeNo)
        {
            Visible = false;
        }
        modify(Recipient1EmployeeName)
        {
            Visible = false;
        }
        modify(Recipient2EmployeeNo)
        {
            Visible = false;
        }
        modify(Recipient2EmployeeName)
        {
            Visible = false;
        }
        modify(RecipientAutoCreateMessage)
        {
            Visible = false;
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
        GuApplServices.TMUserAccessCheck('P5056734');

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

