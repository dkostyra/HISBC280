pageextension 50475 HISpageextension50475 extends "Absences Appl. List/T"
{
    layout
    {
        modify("Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify("Source Employee Planning")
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
        modify("From Date")
        {
            ApplicationArea = All;
        }
        modify("To Date")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA No. Workflow")
        {
            ApplicationArea = All;
        }
        modify("TA Value Workflow")
        {
            ApplicationArea = All;
        }
        modify("Clocking Type")
        {
            ApplicationArea = All;
        }
        modify("Clocking Function")
        {
            ApplicationArea = All;
        }
        modify("Old Clocking")
        {
            ApplicationArea = All;
        }
        modify("Old Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("New Clocking")
        {
            ApplicationArea = All;
        }
        modify("New Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 1")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 2")
        {

            //Unsupported feature: Property Modification (ImplicitType) on ""Stand-In Name 2"(Control 1113500017)".

            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 2")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 2")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 1")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 1")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 2")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 2")
        {
            ApplicationArea = All;
        }
        modify("Entry Date")
        {
            ApplicationArea = All;
        }
        modify("Entry Time")
        {
            ApplicationArea = All;
        }
        modify("Created by User No.")
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify("Process No.")
        {
            ApplicationArea = All;
        }
        modify("Status Integration")
        {
            ApplicationArea = All;
        }
        modify("From Date Integration")
        {
            ApplicationArea = All;
        }
        modify("To Date Integration")
        {
            ApplicationArea = All;
        }
        modify("From Period Date Integration")
        {
            ApplicationArea = All;
        }
        modify("To Period Date Integration")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify(FILESEND)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";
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
        if GcEmplNo <> '' then begin
          Reset;
          SetCurrentKey("Employee No.","Status Appl. Management","From Date","To Date","Line No.");
          FilterGroup(4);
          SetRange("Employee No.",GcEmplNo);
          FilterGroup(0);
          SetFilter("Status Appl. Management",GtStatusFilter);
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

        #1..8
        */
        //end;
}

