pageextension 50388 HISpageextension50388 extends "Alternative Card/T"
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
        modify(Control9)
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


        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 16).OnAction".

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

        GrTimeObjLine.Reset;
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


        //Unsupported feature: Code Modification on ""&Copy to"(Action 17).OnAction".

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
                GrAlternative1."No." := GfCopyTo.CopyBack;
                GrAlternative1.Insert;
                GrAlterLine.Reset;
                GrAlterLine.SetRange(GrAlterLine."Alternative No.","No.");
                if GrAlterLine.Find('-') then begin
                  repeat
                    GrAlterLine1.Copy(GrAlterLine);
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
                GrAlterLine.SetRange(GrAlterLine."Alternative No.",Rec."No.");
        #13..26
        */
        //end;
    }

    var
        LiNo: Integer;
        LcCode: Code[10];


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


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: LiNo)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056335');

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

