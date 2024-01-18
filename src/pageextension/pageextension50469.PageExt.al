pageextension 50469 HISpageextension50469 extends "Time Journal/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Journal/T"(Page 5056600)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Journal/T"(Page 5056600)".

    layout
    {
        modify(GbAllUser)
        {
            ApplicationArea = All;
        }
        modify(GbInput)
        {
            ApplicationArea = All;
        }
        modify(GbPosted)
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
        modify("TP/Department No.")
        {
            ApplicationArea = All;
        }
        modify("TP/Department Descr.")
        {
            ApplicationArea = All;
        }
        modify("TP/Current Date")
        {
            ApplicationArea = All;
        }
        modify("TP/Present Time")
        {
            ApplicationArea = All;
        }
        modify("TP/Coming Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Coming Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Leaving Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Leaving Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Break Begin Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Break Begin Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Break End Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Break End Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Department Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Department Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Dept. Entry")
        {
            ApplicationArea = All;
        }
        modify("TP/Errand Begin Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Errand Begin Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Errand End Clocking")
        {
            ApplicationArea = All;
        }
        modify("TP/Errand End Reference")
        {
            ApplicationArea = All;
        }
        modify("TP/Time Acc. No. - Miss. Day")
        {
            ApplicationArea = All;
        }
        modify("TP/Time Acc. Des. - Miss. Day")
        {
            ApplicationArea = All;
        }
        modify("TP/Clocking Status")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on ""Employee No."(Control 2).OnLookup".

        //trigger "(Control 2)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GuStdServices.TvMultiUserCheck then begin
          LiCount := 0;
          GvEmployee.Reset;
          if GvEmployee.Find('-') then begin
            repeat
              GvEmployee.DeleteAll;
            until GvEmployee.Next = 0;
          end;
          GrEmployee1.Reset;
          GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
        #11..43
            Rec."Employee No." := GcEmplNo;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..46
        */
        //end;
    }
    actions
    {
        modify("&Post")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Check")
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


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec."TP/Clocking Status" := Rec."TP/Clocking Status"::Created;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        Rec."TP/Clocking Status" := Rec."TP/Clocking Status"::Created;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056600');

        GrSetup.Get('1');
        Reset;
        #5..9
        GbAllUser := false;
        GbInput := true;
        GbPosted := false;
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
        #2..12
        */
        //end;
}

