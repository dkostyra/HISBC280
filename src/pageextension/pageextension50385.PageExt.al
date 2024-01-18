pageextension 50385 HISpageextension50385 extends "Time Object Card/T"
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
        modify("Day Cycle")
        {
            ApplicationArea = All;
        }
        modify("Main-Time Object")
        {
            ApplicationArea = All;
        }
        modify("Target Time per Week")
        {
            ApplicationArea = All;
        }
        modify("Output Export Presence")
        {
            ApplicationArea = All;
        }
        modify("Key Reference No.")
        {
            ApplicationArea = All;
        }
        modify(Control13)
        {
            ApplicationArea = All;
        }
        addafter("Description 2")
        {
            field(HISHide; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
    }
    actions
    {
        modify("&Alternatives")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Day Objects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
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
        modify("&Update Target Hours")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("D&iagnostics")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Copy to")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""D&iagnostics"(Action 24).OnAction".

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

        GrEmployee.Reset;
        #14..20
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
        #11..23
        */
        //end;


        //Unsupported feature: Code Modification on ""&Copy to"(Action 23).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "No." <> '' then begin
          Clear(GfCopyTo);
          if GfCopyTo.RunModal = ACTION::OK then begin
            if GfCopyTo.CopyBack <> '' then begin
        #5..8
                GrTimeObj."No." := GfCopyTo.CopyBack;
                GrTimeObj.Insert;
                GrTObjLine.Reset;
                GrTObjLine.SetRange(GrTObjLine."Time Object No.","No.");
                if GrTObjLine.Find('-') then begin
                  repeat
                    GrTObjLine1.Copy(GrTObjLine);
        #16..23
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."No." <> '' then begin
        #2..11
                GrTObjLine.SetRange(GrTObjLine."Time Object No.",Rec."No.");
        #13..26
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500004)".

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
        WeekRefresh;
        TargetHoursRefresh;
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
        #1..4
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
        GuStdServices.TvUserAccessCheck('F5056332');

        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
        #5..13

        WeekRefresh;
        LineRefresh;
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

