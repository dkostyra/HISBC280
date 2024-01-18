pageextension 50615 HISpageextension50615 extends "Device Card/T"
{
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
        modify("CC/Mobile-Term. Control")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Soft-Term. Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile AT-Workflow Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile TC-Workflow Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Coming Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Leaving Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Errand Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Break Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Abs. Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Dept. Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Project Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile P. Info Inactive")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Passw. Chg. ina.")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Mk.Vac.Appl. ina.")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile A.Vac.Appl. ina.")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Make Corr. ina.")
        {
            ApplicationArea = All;
        }
        modify("CC/Mobile Approve Corr. ina.")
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
        if GuiAllowed then begin
          GuStdServices.TvUserAccessCheck('F5056844');
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GuiAllowed then begin
          GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
          if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
          end else begin
            GbPermissionEnabled := true;
          end;
        end;
        */
        //end;
}

