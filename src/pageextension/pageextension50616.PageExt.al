pageextension 50616 HISpageextension50616 extends "Device List/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Device List/T"(Page 5056845)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Device List/T"(Page 5056845)".

    layout
    {
        modify("Device No.")
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify("Description 2")
        {
            ApplicationArea = All;
        }
        modify(Model)
        {
            ApplicationArea = All;
        }
        modify(Platform)
        {
            ApplicationArea = All;
        }
        modify("OS Version")
        {
            ApplicationArea = All;
        }
        modify("App Version")
        {
            ApplicationArea = All;
        }
        modify("Device Mode")
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("Creation Date")
        {
            ApplicationArea = All;
        }
        modify("Creation Time")
        {
            ApplicationArea = All;
        }
        modify("Last Connection Date")
        {
            ApplicationArea = All;
        }
        modify("Last Connection Time")
        {
            ApplicationArea = All;
        }
        modify("Valid from")
        {
            ApplicationArea = All;
        }
        modify("Valid Until")
        {
            ApplicationArea = All;
        }
        modify("Device State")
        {
            ApplicationArea = All;
        }
    }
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
        GuStdServices.TvUserAccessCheck('F5056844');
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
        */
        //end;
}

