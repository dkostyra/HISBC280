pageextension 50405 HISpageextension50405 extends "EmployeeControlQualiSub/TM"
{
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate)
        {
            ApplicationArea = All;
        }
        modify(QualiType)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupNo)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupResult)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupMarking)
        {
            ApplicationArea = All;
        }
        modify(QualiRefCompGroupComplete)
        {
            ApplicationArea = All;
        }
        modify(QualificationFinished)
        {
            ApplicationArea = All;
        }
        modify(QualiAttainCompGroupNo)
        {
            ApplicationArea = All;
        }
        modify(QualiAttainCompGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiAttainCertificateNo)
        {
            ApplicationArea = All;
        }
        modify(QualiAttainCertificateLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiAttainCertificateDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiInstituteNo)
        {
            ApplicationArea = All;
        }
        modify(QualiInstituteLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiInstituteDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiLocationNo)
        {
            ApplicationArea = All;
        }
        modify(QualiLocationLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiLocationDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiInternalExternal)
        {
            ApplicationArea = All;
        }
        modify(QualiInstructorEmplNoInt)
        {
            ApplicationArea = All;
        }
        modify(QualiInstructorEmplNameInt)
        {
            ApplicationArea = All;
        }
        modify(QualiInstructorEmplNameExt)
        {
            ApplicationArea = All;
        }
        modify(QualiFromTime)
        {
            ApplicationArea = All;
        }
        modify(QualiToTime)
        {
            ApplicationArea = All;
        }
        modify(QualiDurationMinutes)
        {
            ApplicationArea = All;
        }
        modify(QualiStatus)
        {
            ApplicationArea = All;
        }
        modify(QualiPriority)
        {
            ApplicationArea = All;
        }
        modify(QualiCostsAttendant)
        {
            ApplicationArea = All;
        }
        modify(QualiAttendantStatus)
        {
            ApplicationArea = All;
        }
        modify(QualiActivityRequestAttendant)
        {
            ApplicationArea = All;
        }
        modify(QualiAttendAssessLevelNo)
        {
            ApplicationArea = All;
        }
        modify(QualiAttendAssessLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiAttendAssessLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiSupervAssessLevelNo)
        {
            ApplicationArea = All;
        }
        modify(QualiSupervAssessLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(QualiSupervAssessLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiRequiredCompGroupNo)
        {
            ApplicationArea = All;
        }
        modify(QualiRequiredCompGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(QualiPerformSkilled)
        {
            ApplicationArea = All;
        }
        modify(QualiDateNextAssessment)
        {
            ApplicationArea = All;
        }
        modify(QualiFurtherTrainingRequired)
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
        modify("<Action4511113500184>")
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


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..12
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

        #1..15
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
        #4..28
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
        #1..31
        if GrEmplControl.FindLast then begin
        #33..38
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
          GbQualiCompGroup := false;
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


        //Unsupported feature: Code Modification on "FillQualiFinishedCurrent(PROCEDURE 1000000002)".

        //procedure FillQualiFinishedCurrent();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.QualiAttainCompGroupNo <> '' then begin
          if GrSetupTM.AutoGenerateCompGroupByQuali > 0 then begin
            LiLineNumber := 1;
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
            if GrEmplControl.Find('+') then begin
              LiLineNumber := GrEmplControl."Line No." + 1;
            end;
            GrEmplControl.Reset;
        #10..31
            LiLineNumber := 1;
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
            if GrEmplControl.Find('+') then begin
              LiLineNumber := GrEmplControl."Line No." + 1;
            end;
            GrEmplControl.Reset;
        #39..51
            Message(TgText050);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
            if GrEmplControl.FindLast then begin
        #7..34
            if GrEmplControl.FindLast then begin
        #36..54
        */
        //end;


        //Unsupported feature: Code Modification on "FillEmplCGPGroupLineCurrent(PROCEDURE 1000000007)".

        //procedure FillEmplCGPGroupLineCurrent();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GrCGPGroup.Get(Rec.QualiAttainCompGroupNo) then begin
          exit;
        end;

        LiLineNumber := 1;
        GrEmplCGPGroup.Reset;
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",Rec."Employee No.");
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup.CompGoalPotGroupNo,Rec.QualiAttainCompGroupNo);
        if GrEmplCGPGroup.Find('+') then begin
          LiLineNumber := GrEmplCGPGroup.CompGoalPotGroupLineNo + 100;
        end;

        #13..33
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupNo,Rec.QualiAttainCompGroupNo);
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupLineNo,LiLineNumber);
        if GrEmplCGPGroupLine.Find('-') then begin
          repeat
            GrEmplCGPGroupLine.DeleteAll;
          until GrEmplCGPGroupLine.Next = 0;
        end;
        GrCGPGroupLine.Reset;
        GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,Rec.QualiAttainCompGroupNo);
        #43..95

        Rec.QualiRefCompGroupNo := Rec.QualiAttainCompGroupNo;
        Rec.QualiRefCompGroupLineNo := LiLineNumber;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        if GrEmplCGPGroup.FindLast then begin
        #10..36
          GrEmplCGPGroupLine.DeleteAll;
        #40..98
        */
        //end;


        //Unsupported feature: Code Modification on "FillQualiFinishedAll(PROCEDURE 1000000004)".

        //procedure FillQualiFinishedAll();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PrEmplControlAdditive.QualiAttainCompGroupNo <> '' then begin
          if GrSetupTM.AutoGenerateCompGroupByQuali > 0 then begin
            LiLineNumber := 1;
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.",PrEmplControlAdditive."Employee No.");
            if GrEmplControl.Find('+') then begin
              LiLineNumber := GrEmplControl."Line No." + 1;
            end;
            GrEmplControl.Reset;
        #10..31
            LiLineNumber := 1;
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.",PrEmplControlAdditive."Employee No.");
            if GrEmplControl.Find('+') then begin
              LiLineNumber := GrEmplControl."Line No." + 1;
            end;
            GrEmplControl.Reset;
        #39..51
            Message(TgText050);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
            if GrEmplControl.FindLast then begin
        #7..34
            if GrEmplControl.FindLast then begin
        #36..54
        */
        //end;


        //Unsupported feature: Code Modification on "FillEmplCGPGroupLineAll(PROCEDURE 1000000006)".

        //procedure FillEmplCGPGroupLineAll();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GrCGPGroup.Get(PrEmplControlAdditive.QualiAttainCompGroupNo) then begin
          exit;
        end;

        LiLineNumber := 1;
        GrEmplCGPGroup.Reset;
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",PrEmplControlAdditive."Employee No.");
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup.CompGoalPotGroupNo,PrEmplControlAdditive.QualiAttainCompGroupNo);
        if GrEmplCGPGroup.Find('+') then begin
          LiLineNumber := GrEmplCGPGroup.CompGoalPotGroupLineNo + 100;
        end;

        #13..33
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupNo,PrEmplControlAdditive.QualiAttainCompGroupNo);
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupLineNo,LiLineNumber);
        if GrEmplCGPGroupLine.Find('-') then begin
          repeat
            GrEmplCGPGroupLine.DeleteAll;
          until GrEmplCGPGroupLine.Next = 0;
        end;
        GrCGPGroupLine.Reset;
        GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,PrEmplControlAdditive.QualiAttainCompGroupNo);
        #43..96
        PrEmplControlAdditive.QualiRefCompGroupNo := PrEmplControlAdditive.QualiAttainCompGroupNo;
        PrEmplControlAdditive.QualiRefCompGroupLineNo := LiLineNumber;
        PrEmplControlAdditive.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        if GrEmplCGPGroup.FindLast then begin
        #10..36
          GrEmplCGPGroupLine.DeleteAll;
        #40..99
        */
        //end;
}

