pageextension 50552 HISpageextension50552 extends "EmployeePropGroupCard/TM"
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
        modify(PropertyGroupNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyGroupLineNo)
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
        modify(AssessorType)
        {
            ApplicationArea = All;
        }
        modify(AssessmentComplete)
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
        modify("<EmployeePropGroupSub/TM>")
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
        GuApplServices.TMUserAccessCheck('P5056781');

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


        //Unsupported feature: Code Modification on "FillEmplPropGroupLine(PROCEDURE 1000000000)".

        //procedure FillEmplPropGroupLine();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GrSetupTM.BeginOfCurrentPeriod <> 0D) and (GrSetupTM.EndOfCurrentPeriod <> 0D) then begin
          if Confirm(TgText003,false) then begin
            Rec.DimensionFromDate := GrSetupTM.BeginOfCurrentPeriod;
        #4..15
          GrEmplPropGroup.Reset;
          GrEmplPropGroup.SetRange(GrEmplPropGroup."Employee No.",Rec."Employee No.");
          GrEmplPropGroup.SetRange(GrEmplPropGroup.PropertyGroupNo,Rec.PropertyGroupNo);
          if GrEmplPropGroup.Find('+') then begin
            Rec.PropertyGroupLineNo := GrEmplPropGroup.PropertyGroupLineNo + 100;
          end;
        end;
        GrEmplPropGroupLine.Reset;
        GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine."Employee No.",Rec."Employee No.");
        GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
        GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyGroupLineNo,Rec.PropertyGroupLineNo);
        if GrEmplPropGroupLine.Find('-') then begin
          repeat
            GrEmplPropGroupLine.DeleteAll;
          until GrEmplPropGroupLine.Next = 0;
        end;
        GrPropGroupLine.Reset;
        GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
        #34..71
          until GrPropGroupLine.Next = 0;
        end;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
          if GrEmplPropGroup.FindLast then begin
        #20..27
          GrEmplPropGroupLine.DeleteAll;
        #31..74
        */
        //end;
}

