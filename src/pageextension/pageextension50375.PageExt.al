pageextension 50375 HISpageextension50375 extends "Time Account Group Card/T"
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
        modify(Control11)
        {
            ApplicationArea = All;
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

        //Unsupported feature: Code Modification on ""&Diagnostics"(Action 13).OnAction".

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

        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."TA Gr. No. Pub. Holiday Filter","No.");
        #15..48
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
        end;

        GrSetup.Reset;
        GrSetup.SetRange(GrSetup."GE/EP/TA-Group Additional Info","No.");
        SetupCreate;
        #12..51
        */
        //end;


        //Unsupported feature: Code Modification on ""&Copy to"(Action 16).OnAction".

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
                GrTAGroup1."No." := GfCopyTo.CopyBack;
                GrTAGroup1.Insert;
                GrTAGrLine.Reset;
                GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.","No.");
                if GrTAGrLine.Find('-') then begin
                  repeat
                    GrTAGrLine1.Copy(GrTAGrLine);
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
                GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",Rec."No.");
        #13..26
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
        GrSetup: Record "TempVision Setup Vol.1/T";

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
        GuStdServices.TvUserAccessCheck('F5056322');

        if GcTAGrNo <> '' then begin
          Reset;
        #5..17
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
        #2..20
        */
        //end;

    procedure SetupCreate()
    begin
        if GrSetup.Find('-') then begin
            GrVarRec.Reset;
            GrVarRec.Init;
            GiRecCount := GiRecCount + 1;
            GrVarRec."Code 1" := PadStr((GcUserID + '..................................................'), 50) + Format(GiRecCount);
            GrVarRec.Insert;
            GrVarRec."Code 3" := GcUserID;
            GrVarRec."Code 4" := Format(GiRecCount);
            GrVarRec."Longtext 1" := TableCaption;
            GrVarRec."Code 5" := "No.";
            GrVarRec."Longtext 7" := Description;
            GrVarRec."Longtext 2" := GrSetup.TableCaption;
            GrVarRec."Code 6" := GrSetup."GE/No.";
            GrVarRec."Longtext 8" := GrSetup."GE/Description";
            GrVarRec.Modify;
        end;
    end;
}

