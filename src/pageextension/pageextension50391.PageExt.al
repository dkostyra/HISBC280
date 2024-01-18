pageextension 50391 HISpageextension50391 extends "Day Object Card/T"
{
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
        modify("Target Object No. 1")
        {
            ApplicationArea = All;
        }
        modify("Target Object No. 2")
        {
            ApplicationArea = All;
        }
        modify("Target Obj. No. Bus. College")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 1")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 2")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 3")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 4")
        {
            ApplicationArea = All;
        }
        modify("Rounding Group No.")
        {
            ApplicationArea = All;
        }
        modify("Supplement Object No.")
        {
            ApplicationArea = All;
        }
        modify("Special Object No.")
        {
            ApplicationArea = All;
        }
        modify("Flexitime (connect Clockings)")
        {
            ApplicationArea = All;
        }
        modify("Off-Breaks")
        {
            ApplicationArea = All;
        }
        modify(Classification)
        {
            ApplicationArea = All;
        }
        modify("Color Duty Scheduling")
        {
            ApplicationArea = All;
        }
        modify("Color Value Duty Scheduling")
        {
            ApplicationArea = All;
        }
        modify("Org-Form/Duty Sched.")
        {
            ApplicationArea = All;
        }
        modify("Org-Value/Duty Sched.")
        {
            ApplicationArea = All;
        }
        modify("DS/Absent Day at Day Object")
        {
            ApplicationArea = All;
        }
        modify("Terminal 1")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 1")
        {
            ApplicationArea = All;
        }
        modify("Terminal 2")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 2")
        {
            ApplicationArea = All;
        }
        modify("Terminal 3")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 3")
        {
            ApplicationArea = All;
        }
        modify("Terminal 4")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 4")
        {
            ApplicationArea = All;
        }
        modify("Terminal 5")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 5")
        {
            ApplicationArea = All;
        }
        modify("Terminal 6")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 6")
        {
            ApplicationArea = All;
        }
        modify("Terminal 7")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 7")
        {
            ApplicationArea = All;
        }
        modify("Terminal 8")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 8")
        {
            ApplicationArea = All;
        }
        modify("Terminal 9")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 9")
        {
            ApplicationArea = All;
        }
        modify("Terminal 10")
        {
            ApplicationArea = All;
        }
        modify("Time Profile 10")
        {
            ApplicationArea = All;
        }
        addafter(Symbol)
        {
            field(HISHide; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
        addafter("Special Object No.")
        {
            field("HISKey Reference No."; "Key Reference No.")
            {
                ApplicationArea = All;
                Caption = 'Key Reference No.';
            }
        }
    }
    actions
    {
        modify("&Target Objects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Break Objects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("T&ime Grid")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Diagnostics")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Copy to")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Check current Object")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("C&heck all Objects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 14).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecCount := 100000;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrAlternativeLine.Reset;
        #14..32
        end else begin
          Message(TgText001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrVarRec.DeleteAll;
        #11..35
        */
        //end;


        //Unsupported feature: Code Modification on ""&Copy to"(Action 18).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "No." <> '' then begin
          Clear(GfCopyTo);
          if GfCopyTo.RunModal = ACTION::OK then begin
            if GfCopyTo.CopyBack <> '' then begin
        #5..12
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."No." <> '' then begin
        #2..15
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500018)".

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


        //Unsupported feature: Code Modification on "OnClosePage".

        //trigger OnClosePage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          GrVarRec.DeleteAll;
        end;
        */
        //end;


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
        GuStdServices.TvUserAccessCheck('F5056338');

        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
        #5..10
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
        #2..13
        */
        //end;
}

