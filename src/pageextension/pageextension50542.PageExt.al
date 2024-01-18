pageextension 50542 HISpageextension50542 extends "JobDescrCGPGroupList/TM"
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
        GuApplServices.TMUserAccessCheck('P5056771');

        GrSetupTM.Get('1');

        #5..9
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
        #2..12
        */
        //end;


        //Unsupported feature: Code Modification on "FillJobCGPGroupLine(PROCEDURE 1000000001)".

        //procedure FillJobCGPGroupLine();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GrSetupTM.BeginOfCurrentPeriod <> 0D) and (GrSetupTM.EndOfCurrentPeriod <> 0D) then begin
          if Confirm(TgText003,false) then begin
            Rec.DimensionFromDate := GrSetupTM.BeginOfCurrentPeriod;
        #4..16
          GrJobCGPGroup.SetRange(GrJobCGPGroup.JobDescriptionNo,Rec.JobDescriptionNo);
          GrJobCGPGroup.SetRange(GrJobCGPGroup.JobDescriptionLineNo,Rec.JobDescriptionLineNo);
          GrJobCGPGroup.SetRange(GrJobCGPGroup.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
          if GrJobCGPGroup.Find('+') then begin
            Rec.CompGoalPotGroupLineNo := GrJobCGPGroup.CompGoalPotGroupLineNo + 100;
          end;
        end;
        #24..26
        GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
        GrJobCGPGroupLine.SetRange(GrJobCGPGroupLine.CompGoalPotGroupLineNo,Rec.CompGoalPotGroupLineNo);
        if GrJobCGPGroupLine.Find('-') then begin
          repeat
            GrJobCGPGroupLine.DeleteAll;
          until GrJobCGPGroupLine.Next = 0;
        end;
        GrCGPGroupLine.Reset;
        GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
        #36..71
          until GrCGPGroupLine.Next = 0;
        end;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19
          if GrJobCGPGroup.FindLast then begin
        #21..29
          GrJobCGPGroupLine.DeleteAll;
        #33..74
        */
        //end;
}

