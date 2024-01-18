pageextension 50556 HISpageextension50556 extends "AssessmentScaleCard/TM"
{
    layout
    {
        modify(CompGoalPotAll1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotCurrentPeriod1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotEvaluationTarget1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleMax1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleNum1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotPerformAssessment1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAssessScaleMax1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAssessScaleNum1)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll1)
        {
            ApplicationArea = All;
        }
        modify(PropertyCurrentPeriod1)
        {
            ApplicationArea = All;
        }
        modify(PropertyEvaluationTarget1)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleMax1)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleNum1)
        {
            ApplicationArea = All;
        }
        modify(PropertyPerformAssessment1)
        {
            ApplicationArea = All;
        }
        modify(PropertyAssessScaleMax1)
        {
            ApplicationArea = All;
        }
        modify(PropertyAssessScaleNum1)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAll2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotCurrentPeriod2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotEvaluationTarget2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleMax2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleNum2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotPerformAssessment2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAssessScaleMax2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAssessScaleNum2)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll2)
        {
            ApplicationArea = All;
        }
        modify(PropertyCurrentPeriod2)
        {
            ApplicationArea = All;
        }
        modify(PropertyEvaluationTarget2)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleMax2)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleNum2)
        {
            ApplicationArea = All;
        }
        modify(PropertyPerformAssessment2)
        {
            ApplicationArea = All;
        }
        modify(PropertyAssessScaleMax2)
        {
            ApplicationArea = All;
        }
        modify(PropertyAssessScaleNum2)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAll3)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotCurrentPeriod3)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleMax3)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleNum3)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll3)
        {
            ApplicationArea = All;
        }
        modify(PropertyCurrentPeriod3)
        {
            ApplicationArea = All;
        }
        modify(PropertyEvaluationTarget3)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleMax3)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleNum3)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotAll4)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotCurrentPeriod4)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleMax4)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotTargetScaleNum4)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll4)
        {
            ApplicationArea = All;
        }
        modify(PropertyCurrentPeriod4)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleMax4)
        {
            ApplicationArea = All;
        }
        modify(PropertyTargetScaleNum4)
        {
            ApplicationArea = All;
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
        GuApplServices.TMUserAccessCheck('P5056724');

        GrSetupTM.Get('1');

        #5..41
              GbJobProp := true;
            end;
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
        #2..44
        */
        //end;
}

