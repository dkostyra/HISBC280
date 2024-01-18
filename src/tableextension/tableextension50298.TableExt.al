tableextension 50298 HIStableextension50298 extends "User Line/T"
{

    //Unsupported feature: Property Modification (Name) on ""User Line/T"(Table 5056251)".

    Caption = 'User Line Vol.1';
    LookupPageID = "User List Vol.1/T";
    DrillDownPageID = "User List Vol.1/T";
    fields
    {
        modify("DS/Def. Entry Absent Days")
        {
            OptionCaption = 'Number,Description 2,Symbol,Character';
        }
        modify(RecordUserNoModify)
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }

        //Unsupported feature: Deletion (FieldCollection) on ""Filter Department No"(Field 1575)".

        field(3; "HISTransfer from Permission Role"; Code[20])
        {
            Caption = 'Transfer from Permission Role';
            TableRelation = "Permission Role/T"."Permission Role No.";
        }
        field(16; "HISDefined as Template"; Boolean)
        {
            Caption = 'Defined as Template';
        }
        field(17; "HISTransfer from Template"; Code[50])
        {
            Caption = 'Transfer from Template';
            TableRelation = "User Line Vol.1/T"."User No." WHERE ("Defined as Template" = CONST (true));
        }
        field(1152; "HISReport Shift Sched.W. Inactive"; Boolean)
        {
            Caption = 'Report Shift Schedul. Week Inactive';
        }
        field(1153; "HISReport Annual Overv. Inactive"; Boolean)
        {
            Caption = 'Report Annual Overv. Inactive';
        }
        field(1176; "HISReport Abs.Req.Overv. Inactive"; Boolean)
        {
            Caption = 'Absent Request Overview Inactive';
        }
        field(1501; "HISTA-Groups blocked for TA-Sums"; Boolean)
        {
            Caption = 'TA-Groups blocked for TA-Sums';
        }
        field(1572; "HISFilter Department No"; Text[80])
        {
            Caption = 'Filter Department No';
        }
        field(1580; "HISFilter Dimension Codes"; Text[250])
        {
            Caption = 'Filter Dimension Codes';
        }
    }


    //Unsupported feature: Code Insertion on "OnDelete".

    //trigger OnDelete()
    //var
    //LbFlag: Boolean;
    //begin
    /*
    LbFlag := false;
    GrUserLine1.Reset;
    GrUserLine1.SetRange(GrUserLine1."Transfer from Template",Rec."User No.");
    if GrUserLine1.Find('-') then begin
      repeat
        if GrUserLine1."User No." <> Rec."User No." then begin
          LbFlag := true;
        end;
      until GrUserLine1.Next = 0;
    end;
    if LbFlag then begin
      Error(TgError001);
    end;

    GrPermUserLine.Reset;
    GrPermUserLine.SetRange(GrPermUserLine."User No.",Rec."User No.");
    if GrPermUserLine.Find('-') then begin
      GrPermUserLine.DeleteAll;
    end;
    */
    //end;


    //Unsupported feature: Code Insertion on "OnInsert".

    //trigger OnInsert()
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;


    //Unsupported feature: Code Insertion on "OnRename".

    //trigger OnRename()
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;

    var
        TgError001: Label 'This user is still assigned as template at other users and cannot be deleted - this assignment has to be deleted first';
        TgError999: Label 'Modifying not allowed for this user';
        GrUserLine1: Record "User Line Vol.1/T";
        GrUserLine2: Record "User Line Vol.2/T";
        GrPermUserLine: Record "Permission User Line/T";
}

