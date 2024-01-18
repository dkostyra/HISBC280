pageextension 50403 HISpageextension50403 extends "Rounding Object Card/T"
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
        modify("Terminal Key")
        {
            ApplicationArea = All;
        }
        modify(Relation)
        {
            ApplicationArea = All;
        }
        modify("Rounding Inactive")
        {
            ApplicationArea = All;
        }
        modify("Rounding Inactive Info-TA")
        {
            ApplicationArea = All;
        }
        modify("Terminal No.")
        {
            ApplicationArea = All;
        }
        modify("Rounding to Actual Clocking")
        {
            ApplicationArea = All;
        }
        modify("Round. in Relation to Com-Act.")
        {
            ApplicationArea = All;
        }
        modify("Begin Rounding Clocking")
        {
            ApplicationArea = All;
        }
        modify("Begin Rounding Reference")
        {
            ApplicationArea = All;
        }
        modify("End Rounding Clocking")
        {
            ApplicationArea = All;
        }
        modify("End Rounding Reference")
        {
            ApplicationArea = All;
        }
        modify("Result Clocking")
        {
            ApplicationArea = All;
        }
        modify("Result Reference")
        {
            ApplicationArea = All;
        }
        modify("Rounding up")
        {
            ApplicationArea = All;
        }
        modify("Tolerance on Rounding up")
        {
            ApplicationArea = All;
        }
        modify("Rounding off")
        {
            ApplicationArea = All;
        }
        modify("Tolerance on Rounding off")
        {
            ApplicationArea = All;
        }
        modify("Overtime Rounding TA No.")
        {
            ApplicationArea = All;
        }
        modify("Absent Time Rounding TA No.")
        {
            ApplicationArea = All;
        }
        modify("From Minutes 1")
        {
            ApplicationArea = All;
        }
        modify("To Minutes 1")
        {
            ApplicationArea = All;
        }
        modify("Then Minutes 1")
        {
            ApplicationArea = All;
        }
        modify("From Minutes 2")
        {
            ApplicationArea = All;
        }
        modify("To Minutes 2")
        {
            ApplicationArea = All;
        }
        modify("Then Minutes 2")
        {
            ApplicationArea = All;
        }
        modify("From Minutes 3")
        {
            ApplicationArea = All;
        }
        modify("To Minutes 3")
        {
            ApplicationArea = All;
        }
        modify("Then Minutes 3")
        {
            ApplicationArea = All;
        }
        modify("From Minutes 4")
        {
            ApplicationArea = All;
        }
        modify("To Minutes 4")
        {
            ApplicationArea = All;
        }
        modify("Then Minutes 4")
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
        addafter("Tolerance on Rounding off")
        {
            field("HISProtected at Deactivation"; "Protected at Deactivation")
            {
                ApplicationArea = All;
                Caption = 'Protected at Deactivation';
            }
            group(HISExtended)
            {
                Caption = 'Extended';
            }
        }
    }
    actions
    {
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


        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 26).OnAction".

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

        GrRoundGroupLine.Reset;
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


        //Unsupported feature: Code Modification on ""&Copy to"(Action 22).OnAction".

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


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500003)".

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
        GuStdServices.TvUserAccessCheck('F5056350');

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

