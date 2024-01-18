pageextension 50429 HISpageextension50429 extends "JobDescriptionList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""JobDescriptionList/TM"(Page 5056395)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""JobDescriptionList/TM"(Page 5056395)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""JobDescriptionList/TM"(Page 5056395)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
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
        modify(JobGroup)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupNo)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesAssignedActive)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesAssignedTotal)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesRequired)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesBalance)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500252>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500253>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action17>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action19>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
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
        GuApplServices.TMUserAccessCheck('P5056395');

        GrSetupTM.Get('1');

        GoRelatedInformation := GoRelatedInformation::Job;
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
        #2..5
        */
        //end;
}

