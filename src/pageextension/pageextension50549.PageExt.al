pageextension 50549 HISpageextension50549 extends "EmployeeCGPGroupCard/TM"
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
        modify(CompGoalPotGroupNo)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(Type)
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify(Description2)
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
        modify(AssessmentResult)
        {
            ApplicationArea = All;
        }
        modify(AssessmentMarking)
        {
            ApplicationArea = All;
        }
        modify(TotalPoints)
        {
            ApplicationArea = All;
        }
        modify(IndividualFactor)
        {
            ApplicationArea = All;
        }
        modify(FactorPoints)
        {
            ApplicationArea = All;
        }
        modify("LZin%")
        {
            ApplicationArea = All;
        }
        modify(AssessorType)
        {
            ApplicationArea = All;
        }
        modify(AssessmentComplete)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToQualiNo)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToQualiLineNo)
        {
            ApplicationArea = All;
        }
        modify(RefToQualiEmplAddLineNo)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToQualiDescr)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToInterviewNo)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToInterviewLineNo)
        {
            ApplicationArea = All;
        }
        modify(RefToInterviewEmplAddLineNo)
        {
            ApplicationArea = All;
        }
        modify(ReferenceToInterviewDescr)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription)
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
        modify("<EmployeeCGPGroupSub/TM>")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1000000001>")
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
        GuStdServices: Codeunit "StandardServices/T";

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
        GuApplServices.TMUserAccessCheck('P5056778');

        GrSetupTM.Get('1');

        #5..27
        end;

        GtAssessmentDeviating := '||||||||||';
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
        #2..30
        */
        //end;


        //Unsupported feature: Code Modification on "FillEmplCGPGroupLine(PROCEDURE 1000000000)".

        //procedure FillEmplCGPGroupLine();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GrSetupTM.BeginOfCurrentPeriod <> 0D) and (GrSetupTM.EndOfCurrentPeriod <> 0D) then begin
          if Confirm(TgText003,false) then begin
            Rec.DimensionFromDate := GrSetupTM.BeginOfCurrentPeriod;
        #4..16
          GrEmplCGPGroup.Reset;
          GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",Rec."Employee No.");
          GrEmplCGPGroup.SetRange(GrEmplCGPGroup.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
          if GrEmplCGPGroup.Find('+') then begin
            Rec.CompGoalPotGroupLineNo := GrEmplCGPGroup.CompGoalPotGroupLineNo + 100;
          end;
        end;
        GrEmplCGPGroupLine.Reset;
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine."Employee No.",Rec."Employee No.");
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupLineNo,Rec.CompGoalPotGroupLineNo);
        if GrEmplCGPGroupLine.Find('-') then begin
          repeat
            GrEmplCGPGroupLine.DeleteAll;
          until GrEmplCGPGroupLine.Next = 0;
        end;
        GrCGPGroupLine.Reset;
        GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
        #35..85
          until GrCGPGroupLine.Next = 0;
        end;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19
          if GrEmplCGPGroup.FindLast then begin
        #21..28
          GrEmplCGPGroupLine.DeleteAll;
        #32..88
        */
        //end;
}

