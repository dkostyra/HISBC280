pageextension 50397 HISpageextension50397 extends "Time Grid Card/T"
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
        modify("Dynamic Status")
        {
            ApplicationArea = All;
        }
        modify("Object Class")
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Current Date")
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


        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 20).OnAction".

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

        GrDayObj.Reset;
        #14..81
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
        #11..84
        */
        //end;


        //Unsupported feature: Code Modification on ""&Copy to"(Action 21).OnAction".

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
                GrTimeGrid1."No." := GfCopyTo.CopyBack;
                GrTimeGrid1.Insert;
                GrTGridLine.Reset;
                GrTGridLine.SetRange(GrTGridLine."Time Grid No.","No.");
                if GrTGridLine.Find('-') then begin
                  repeat
                    GrTGridLine1.Copy(GrTGridLine);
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
                GrTGridLine.SetRange(GrTGridLine."Time Grid No.",Rec."No.");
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

        if (GcEmplNo <> '') and (GdDate <> 0D) then begin
        #9..40
            until GrTGridLine.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          GrVarRec.DeleteAll;
        #6..43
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
        GuStdServices.TvUserAccessCheck('F5056344');

        if (GcGridNo = '') and (GcEmplNo = '') and (GdDate = 0D) then begin
          Rec.Reset;
        #5..38
            Rec.Modify;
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
        #2..41
        */
        //end;
}

