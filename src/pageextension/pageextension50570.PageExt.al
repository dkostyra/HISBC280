pageextension 50570 HISpageextension50570 extends "EmployeeCGPGroupListPart/TM"
{
    layout
    {
        modify(Type)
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
    }
    actions
    {
        modify("<Action1113500165>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500166>")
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
        GuApplServices.TMUserAccessCheck('P5056779');

        GrSetupTM.Get('1');

        #5..8
          if Rec.Find('-') then;
          FilterGroup(0);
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
        #2..11
        */
        //end;


        //Unsupported feature: Code Modification on "OnQueryClosePage".

        //trigger OnQueryClosePage(CloseAction: Action): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        GrEmplControl.SetRange(GrEmplControl.ProcessingType,GrEmplControl.ProcessingType::"Employee Competence/Goal/Potential/Property");
        #4..20
              LiLineNumber := 1;
              GrEmplControl.Reset;
              GrEmplControl.SetRange(GrEmplControl."Employee No.",GrEmplCGPGroup."Employee No.");
              if GrEmplControl.Find('+') then begin
                LiLineNumber := GrEmplControl."Line No." + 1;
              end;
              GrEmplControl.Reset;
        #28..64
            end;
          until GrEmplCGPGroup.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..23
              if GrEmplControl.FindLast then begin
        #25..67
        */
        //end;


        //Unsupported feature: Code Modification on "FillEmplCGPGroupLine(PROCEDURE 1000000001)".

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


        //Unsupported feature: Code Modification on "FillDuplicateCGPGroupLine(PROCEDURE 1000000009)".

        //procedure FillDuplicateCGPGroupLine();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNumber := 1;
        GrEmplCGPGroup.Reset;
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",GvEmplCGPGroup."Employee No.");
        GrEmplCGPGroup.SetRange(GrEmplCGPGroup.CompGoalPotGroupNo,GvEmplCGPGroup.CompGoalPotGroupNo);
        if GrEmplCGPGroup.Find('+') then begin
          LiLineNumber := GrEmplCGPGroup.CompGoalPotGroupLineNo + 100;
        end;

        #9..19
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupNo,GvEmplCGPGroup.CompGoalPotGroupNo);
        GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine.CompGoalPotGroupLineNo,LiLineNumber);
        if GrEmplCGPGroupLine.Find('-') then begin
          repeat
            GrEmplCGPGroupLine.DeleteAll;
          until GrEmplCGPGroupLine.Next = 0;
        end;
        GrCGPGroupLine.Reset;
        GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,GvEmplCGPGroup.CompGoalPotGroupNo);
        #29..74
            GrEmplCGPGroupLine.Modify(true);
          until GrCGPGroupLine.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        if GrEmplCGPGroup.FindLast then begin
        #6..22
          GrEmplCGPGroupLine.DeleteAll;
        #26..77
        */
        //end;
}

