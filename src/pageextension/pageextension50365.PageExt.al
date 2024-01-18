pageextension 50365 HISpageextension50365 extends "UserList/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""UserList/TM"(Page 5056302)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""UserList/TM"(Page 5056302)".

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
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFrom1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFromDescr1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueTo1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueToDescr1)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupNo1)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupDescr1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeNOT1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFrom2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFromDescr2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueTo2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueToDescr2)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupNo2)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupDescr2)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeNOT2)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFromCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueFromDescrCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueToCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueToDescrCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupNoCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionGroupDescrCockpit)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeNOTCockpit)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500001>")
        {
            Visible = false;
        }
        modify("<Action1113500018>")
        {
            Visible = false;
        }
        modify("<Action1113500161>")
        {
            Visible = false;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GfUser(Variable 1000000000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfUser : "User List/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfUser : "User List Vol.1/T";
    //Variable type has not been exported.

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
        GuApplServices.TMUserAccessCheck('P5056302');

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

