pageextension 50603 HISpageextension50603 extends "Performance-Review/TM"
{
    layout
    {
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GtFilterCompGoalPotGroup)
        {
            ApplicationArea = All;
        }
        modify(GdFromDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action5>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";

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
        //GuStdServices.TvUserAccessCheck('F5056826');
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

