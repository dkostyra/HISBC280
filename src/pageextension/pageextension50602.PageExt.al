pageextension 50602 HISpageextension50602 extends "Approve TC Appl./T"
{
    layout
    {
        modify("W/Employee No.")
        {
            ApplicationArea = All;
        }
        modify("W/Name")
        {
            ApplicationArea = All;
        }
        modify("W/From Date")
        {
            ApplicationArea = All;
        }
        modify("W/Comment")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Date")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Time")
        {
            ApplicationArea = All;
        }
        modify("W/Entered by User No.")
        {
            ApplicationArea = All;
        }
        modify("W/Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify("W/Clocking Type")
        {
            ApplicationArea = All;
        }
        modify("W/Clocking Function")
        {
            ApplicationArea = All;
        }
        modify("W/Old Clocking")
        {
            ApplicationArea = All;
        }
        modify("W/Old Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("W/Old Input")
        {
            ApplicationArea = All;
        }
        modify("W/Old Order No.")
        {
            ApplicationArea = All;
        }
        modify("W/Old Task No.")
        {
            ApplicationArea = All;
        }
        modify("W/Old Dim.1")
        {
            ApplicationArea = All;
        }
        modify("W/Old Dim.2")
        {
            ApplicationArea = All;
        }
        modify("W/Old Dim.3")
        {
            ApplicationArea = All;
        }
        modify("W/Old Dim.4")
        {
            ApplicationArea = All;
        }
        modify("W/New Clocking")
        {
            ApplicationArea = All;
        }
        modify("W/New Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("W/New Input")
        {
            ApplicationArea = All;
        }
        modify("W/New Order No.")
        {
            ApplicationArea = All;
        }
        modify("W/New Task No.")
        {
            ApplicationArea = All;
        }
        modify("W/New Dim.1")
        {
            ApplicationArea = All;
        }
        modify("W/New Dim.2")
        {
            ApplicationArea = All;
        }
        modify("W/New Dim.3")
        {
            ApplicationArea = All;
        }
        modify("W/New Dim.4")
        {
            ApplicationArea = All;
        }
        modify("W/Superior No. 1")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Name 1")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Confirmation y 1")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Confirmation n 1")
        {
            ApplicationArea = All;
        }
        modify("W/Comment on Superior 1")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Date 1")
        {
            ApplicationArea = All;
        }
        modify("W/Superior No. 2")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Name 2")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Confirmation y 2")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Confirmation n 2")
        {
            ApplicationArea = All;
        }
        modify("W/Comment on Superior 2")
        {
            ApplicationArea = All;
        }
        modify("W/Superior Date 2")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "TgText052(Variable 1113500028)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText052 : DEU=Tarifurlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText052 : DEU=Urlaub verplant;ENU=Agreed Vacation Planned;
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
        GrSetup.Get('1');

        if GcDefEmplNo <> '' then begin
        #4..52
        if GrEmployee.Get(GrEmplFieldLine."W/Employee No.") then begin
          CalculateRemVac;
        end;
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

        #1..55
        */
        //end;
}

