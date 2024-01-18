pageextension 50362 HISpageextension50362 extends "EmployeeControlAdditiveSub/TM"
{
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate1)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate1)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupResult)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupMarking)
        {
            ApplicationArea = All;
        }
        modify(InterviewRefCompGroupComplete)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription1)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry)
        {
            ApplicationArea = All;
        }
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500011>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500182>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500183>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        TgError999: Label 'Modifying not allowed for this user';

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..27
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..30
        */
        //end;


        //Unsupported feature: Code Modification on "OnInsertRecord".

        //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..42
        LiLineNumber := 1;
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        if GrEmplControl.Find('+') then begin
          LiLineNumber := GrEmplControl."Line No." + 1;
        end;
        Rec."Line No." := LiLineNumber;
        if Rec.DateOfEntry = 0D then begin
          Rec.DateOfEntry := Today;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..45
        if GrEmplControl.FindLast then begin
        #47..52
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetupTM.Get('1');

        Rec.Reset;
        #4..24
        if GrSetupTM.OutputAssessQualiInterInactive then begin
          GbInterviewCompGroup := false;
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

        #1..27
        */
        //end;
}

