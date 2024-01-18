pageextension 50577 HISpageextension50577 extends "Time Account Select/T"
{

    //Unsupported feature: Property Modification (Name) on ""Time Account Select/T"(Page 5056806)".

    Caption = 'Time Account List';

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Account Select/T"(Page 5056806)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""Time Account Select/T"(Page 5056806)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Time Account Select/T"(Page 5056806)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""Time Account Select/T"(Page 5056806)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Account Select/T"(Page 5056806)".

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
        modify("Description 2")
        {
            ApplicationArea = All;
        }
        modify(Symbol)
        {
            ApplicationArea = All;
        }
        modify(Character)
        {
            ApplicationArea = All;
        }
        modify(IDLohnart1)
        {
            ApplicationArea = All;
        }
        modify(IDLohnart2)
        {
            ApplicationArea = All;
        }
        modify(IDLohnartFehltag)
        {
            ApplicationArea = All;
        }
        modify(IDLohnartBDE)
        {
            ApplicationArea = All;
        }
        modify(IDZeitkontennrVortrag)
        {
            ApplicationArea = All;
        }
        modify(IDZeitkontennrNachtrag)
        {
            ApplicationArea = All;
        }
        modify("Time Card Column Type 1")
        {
            ApplicationArea = All;
        }
        modify("Time Card Column Type 2")
        {
            ApplicationArea = All;
        }
        modify("Time Card Column Landsc.Format")
        {
            ApplicationArea = All;
        }
        modify("Sorting Footer 1-9999 right")
        {
            Caption = 'Foot 1-25';
            ApplicationArea = All;
        }
        modify("Sorting Total 1-9999 left")
        {
            Caption = 'Total 1-25';
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500001>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500004>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500006>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500002)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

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
        GuStdServices.TvUserAccessCheck('F5056320');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..13
          end;
        end;
        FilterGroup(0);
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
        #2..16
        */
        //end;
}

