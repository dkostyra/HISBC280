pageextension 50380 HISpageextension50380 extends "Algorithm Card/T"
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
        modify("Link 1")
        {
            ApplicationArea = All;
        }
        modify("Empl. Field/Individual")
        {
            ApplicationArea = All;
        }
        modify("Link 2")
        {
            ApplicationArea = All;
        }
        modify("Constant (Min/Day)")
        {
            ApplicationArea = All;
        }
        modify(Control19)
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


        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 24).OnAction".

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

        GrCASE.Reset;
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


        //Unsupported feature: Code Modification on ""&Copy to"(Action 25).OnAction".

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
                GrAlgorithm1."No." := GfCopyTo.CopyBack;
                GrAlgorithm1.Insert;
                GrAlgoLine.Reset;
                GrAlgoLine.SetRange(GrAlgoLine."Algorithm No.","No.");
                if GrAlgoLine.Find('-') then begin
                  repeat
                    GrAlgoLine1.Copy(GrAlgoLine);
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
                GrAlgoLine.SetRange(GrAlgoLine."Algorithm No.",Rec."No.");
        #13..26
        */
        //end;
    }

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
        GuStdServices.TvUserAccessCheck('F5056327');

        if GcAlgoNo <> '' then begin
          Reset;
        #5..16
            end;
          end;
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
        #2..19
        */
        //end;
}

