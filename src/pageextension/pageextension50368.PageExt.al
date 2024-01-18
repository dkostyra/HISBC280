pageextension 50368 HISpageextension50368 extends "Terminal Services/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Terminal Services/T"(Page 5056305)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Terminal Services/T"(Page 5056305)".

    layout
    {
        modify(GoFunction)
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GdFrDat)
        {
            ApplicationArea = All;
        }
        modify(GdToDat)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action2>")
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
        GuStdServices.TvUserAccessCheck('F5056305');

        GrSetup.Get('1');
        GrSetup2.Get('1');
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


        //Unsupported feature: Code Modification on "AnalAbsClock(PROCEDURE 1)".

        //procedure AnalAbsClock();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecCount := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';
        GrVarRecForm.Reset;
        if GrVarRecForm.Find('-') then begin
          repeat
            GrVarRecForm.DeleteAll;
          until GrVarRecForm.Next = 0;
        end;

        LbFlag := false;
        #13..88
        end else begin
          Message(TgText004);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          GrVarRecForm.DeleteAll;
        #10..91
        */
        //end;


        //Unsupported feature: Code Modification on "AnalFDCAbsClock(PROCEDURE 2)".

        //procedure AnalFDCAbsClock();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecCount := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';
        GrVarRecForm.Reset;
        if GrVarRecForm.Find('-') then begin
          repeat
            GrVarRecForm.DeleteAll;
          until GrVarRecForm.Next = 0;
        end;

        if FILE.Exists(GrSetup."CC/Path/Datafile FDC-Scrap.Dat") then begin
        #13..51
        end else begin
          Message(TgText005);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          GrVarRecForm.DeleteAll;
        #10..54
        */
        //end;


        //Unsupported feature: Code Modification on "AnalTerminalFileRec(PROCEDURE 3)".

        //procedure AnalTerminalFileRec();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecCount := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';
        GrVarRecForm.Reset;
        if GrVarRecForm.Find('-') then begin
          repeat
            GrVarRecForm.DeleteAll;
          until GrVarRecForm.Next = 0;
        end;

        if FILE.Exists(GrSetup."CC/Path/File Filesend.Dat1") then begin
        #13..110
        end else begin
          Message(TgText005);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          GrVarRecForm.DeleteAll;
        #10..113
        */
        //end;


        //Unsupported feature: Code Modification on "AnalGARBAGE(PROCEDURE 4)".

        //procedure AnalGARBAGE();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecCount := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';
        GrVarRecForm.Reset;
        if GrVarRecForm.Find('-') then begin
          repeat
            GrVarRecForm.DeleteAll;
          until GrVarRecForm.Next = 0;
        end;

        if FILE.Exists(GrSetup."CC/Path/File External.Dat1" + TgText008) then begin
        #13..51
        end else begin
          Message(TgText005);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
          GrVarRecForm.DeleteAll;
        #10..54
        */
        //end;
}

