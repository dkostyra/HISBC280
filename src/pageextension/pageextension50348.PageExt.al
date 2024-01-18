pageextension 50348 HISpageextension50348 extends "Time Correction CallRun/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Correction CallRun/T"(Page 5056277)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Correction CallRun/T"(Page 5056277)".

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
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
        GuStdServices.TvUserAccessCheck('F5056277');

        Rec.Reset;
        Rec.SetCurrentKey(Rec."Employee No.",Rec."Current Date",Rec."Line No.");
        #5..21
            Rec.Reset;
            Rec.SetCurrentKey(Rec."Employee No.",Rec."Current Date",Rec."Line No.");
            Rec.SetRange(Rec."Employee No.",GrEmployee."No.");
            if Rec.Find('+') then begin
              LiLineNumber := Rec."Line No." + 1;
            end;
            Rec.Init;
        #29..42
        GfTimeCorrection.Run;

        Error('');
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
        #2..24
            if Rec.FindLast then begin
        #26..45
        */
        //end;
}

