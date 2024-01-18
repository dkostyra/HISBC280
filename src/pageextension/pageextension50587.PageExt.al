pageextension 50587 HISpageextension50587 extends "EmployeeControlInterCard/TM"
{
    layout
    {
        modify(AttachmentExisting3)
        {
            ApplicationArea = All;
        }
        modify(ProcessingType3)
        {
            ApplicationArea = All;
        }
        modify(PropertyType3)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo3)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo3)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription3)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate3)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate3)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode3)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue3)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription3)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo3)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo3)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr3)
        {
            ApplicationArea = All;
        }
        modify(InterviewType)
        {
            ApplicationArea = All;
        }
        modify(InterviewSubject)
        {
            ApplicationArea = All;
        }
        modify(InterviewDateScheduled)
        {
            ApplicationArea = All;
        }
        modify(InterviewFromTimeScheduled)
        {
            ApplicationArea = All;
        }
        modify(InterviewToTimeScheduled)
        {
            ApplicationArea = All;
        }
        modify(InterviewDurationMinScheduled)
        {
            ApplicationArea = All;
        }
        modify(InterviewOutlookInvSended)
        {
            ApplicationArea = All;
        }
        modify(Comment3)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry3)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplGroupNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplGroupDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "InterviewAttendEmplGroupDescr(Control 1000000009)".

            ApplicationArea = All;
        }
        modify(InterviewAttendEmplNo1)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplName1)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplNo2)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplName2)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplNo3)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplName3)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplNo4)
        {
            ApplicationArea = All;
        }
        modify(InterviewAttendEmplName4)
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
        modify(InterviewDateHappened)
        {
            ApplicationArea = All;
        }
        modify(InterviewFromTimeHappened)
        {
            ApplicationArea = All;
        }
        modify(InterviewToTimeHappened)
        {
            ApplicationArea = All;
        }
        modify(InterviewDurationMinHappened)
        {
            ApplicationArea = All;
        }
        modify(InterviewNextAppointment)
        {
            ApplicationArea = All;
        }
        modify(InterviewLocationNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewLocationLineNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewLocationDescr)
        {
            ApplicationArea = All;
        }
        modify(InterviewApplOnSchedule)
        {
            ApplicationArea = All;
        }
        modify(InterviewApplDocumentsComplete)
        {
            ApplicationArea = All;
        }
        modify(InterviewApplCommentPositive)
        {
            ApplicationArea = All;
        }
        modify(InterviewApplCommentNegative)
        {
            ApplicationArea = All;
        }
        modify(InterviewImpressAssLevelNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewImpressAssLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewImpressAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(InterviewAppearAssLevelNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewAppearAssLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(InterviewAppearAssLevelDescr)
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
        GuApplServices.TMUserAccessCheck('P5056816');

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

