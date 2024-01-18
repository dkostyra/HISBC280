pageextension 50356 HISpageextension50356 extends "Organization Forms Select/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Organization Forms Select/T"(Page 5056293)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Organization Forms Select/T"(Page 5056293)".

    layout
    {
        modify("Org-Form Code")
        {
            ApplicationArea = All;
        }
        modify("Org-Form Type")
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
        modify("Key Reference No.")
        {
            ApplicationArea = All;
        }
        modify("Main-Department")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Division")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Activity")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Company")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Pay Group")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Group 1")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Group 2")
        {
            ApplicationArea = All;
        }
        modify("Inferior to Group 3")
        {
            ApplicationArea = All;
        }
        modify("Dept.Output Export Presence")
        {
            ApplicationArea = All;
        }
        modify("Dept.Minimum Capacity")
        {
            ApplicationArea = All;
        }
        modify("Terminal Entry")
        {
            ApplicationArea = All;
        }
        modify("Bonus Percent Factor")
        {
            ApplicationArea = All;
        }
        modify("Bonus Time Account Source")
        {
            ApplicationArea = All;
        }
        modify("Bonus Time Account Destination")
        {
            ApplicationArea = All;
        }
        modify("Split-Time Multiplier (Bonus)")
        {
            ApplicationArea = All;
        }
        modify("Sum Target Times (Bonus)")
        {
            ApplicationArea = All;
        }
        modify("M1.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M1.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M1.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M2.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M2.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M2.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M3.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M3.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M3.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M4.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M4.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M4.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M5.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M5.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M5.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M6.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M6.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M6.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M7.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M7.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M7.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M8.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M8.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M8.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M9.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M9.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M9.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M10.Minimum Code")
        {
            ApplicationArea = All;
        }
        modify("M10.Maximum Code")
        {
            ApplicationArea = All;
        }
        modify("M10.Bonus Value")
        {
            ApplicationArea = All;
        }
        modify("M.Bonus Code processed")
        {
            ApplicationArea = All;
        }
        modify("M.Bonus Value processed")
        {
            ApplicationArea = All;
        }
        modify("M.Date processed")
        {
            ApplicationArea = All;
        }
        modify(Active)
        {
            Visible = false;
        }
    }
    actions
    {
        modify("<Action11264>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500099>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500100>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11265>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500122>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500123>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500135>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11266>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11113500182>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action112751>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action112752>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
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
        GuStdServices.TvUserAccessCheck('F5056290');

        Rec.Reset;
        Rec.SetRange(Rec."Org-Form Type",0);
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
        #2..4
        */
        //end;
}

