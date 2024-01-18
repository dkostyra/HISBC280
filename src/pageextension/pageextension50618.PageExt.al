pageextension 50618 HISpageextension50618 extends "EmployeeControlCommLineList/TM"
{
    layout
    {
        modify(GeneralInfoClassPropertyType)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500163>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500164>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    //Unsupported feature: Property Modification (Id) on "TgError999(Variable 1000000058)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError999 : 1000000058;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError999 : 1000000010;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgError999(Variable 1000000058)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError999 : DEU="Falsches System-Passwort - raus hier ";ENU=Passwort invalid - get out;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError999 : DEU=Bearbeitung des Datensatzes für diesen Benutzer nicht gestattet!;ENU=Modifying not allowed for this user;
    //Variable type has not been exported.

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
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
        GuApplServices.TMUserAccessCheck('P5056847');

        GrSetupTM.Get('1');

        #5..10
        Rec.SetRange(Rec.DimensionFromDate,GdFrDate);
        Rec.SetRange(Rec.DimensionToDate,GdToDate);
        Rec.FilterGroup(0);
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
        #2..13
        */
        //end;
}

