pageextension 50585 HISpageextension50585 extends "EmployeeControlQualiCard/TM"
{
    layout
    {
        modify(AttachmentExisting1)
        {
            ApplicationArea = All;
        }
        modify(ProcessingType1)
        {
            ApplicationArea = All;
        }
        modify(PropertyType1)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo1)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo1)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription1)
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
        modify(ClassPropertyNo1)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo1)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr1)
        {
            ApplicationArea = All;
        }
        modify(QualiType)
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
        modify(QualificationFinished)
        {
            ApplicationArea = All;
        }
        modify(Comment1)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry1)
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
        modify(EmployeeToDoSub)
        {
            ApplicationArea = All;
        }
        modify("<GtDropZone>")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "QualificationFinished(Control 1000000003).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.QualificationFinished then begin
          if Rec.QualiAttainCompGroupNo <> '' then begin
            if GrSetupTM.AutoGenerateCompGroupByQuali > 0 then begin
              LiLineNumber := 1;
              GrEmplControl.Reset;
              GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
              if GrEmplControl.Find('+') then begin
                LiLineNumber := GrEmplControl."Line No." + 1;
              end;
              GrEmplControl.Reset;
        #11..32
              LiLineNumber := 1;
              GrEmplControl.Reset;
              GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
              if GrEmplControl.Find('+') then begin
                LiLineNumber := GrEmplControl."Line No." + 1;
              end;
              GrEmplControl.Reset;
        #40..53
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
              if GrEmplControl.FindLast then begin
        #8..35
              if GrEmplControl.FindLast then begin
        #37..56
        */
        //end;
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
        modify("<Action46>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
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
        #4..10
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

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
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

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056814');

        GrSetupTM.Get('1');

        #5..31
        if GrSetupTM.DropZoneInactive then begin
          GbDropZone := false;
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
        #2..34
        */
        //end;


        //Unsupported feature: Code Modification on "FillEmplCGPGroupLine(PROCEDURE 1000000001)".

        //procedure FillEmplCGPGroupLine();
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
}

