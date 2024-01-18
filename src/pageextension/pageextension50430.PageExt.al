pageextension 50430 HISpageextension50430 extends "EmployeeAssSumsSetupCard/TM"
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
        modify("Employee User ID")
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess2)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess2)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess3)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess3)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeAccess4)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueAccess4)
        {
            ApplicationArea = All;
        }
        modify(PerformanceAssessment)
        {
            ApplicationArea = All;
        }
        modify(CompetenceAssessment)
        {
            ApplicationArea = All;
        }
        modify(GoalAssessment)
        {
            ApplicationArea = All;
        }
        modify(PotentialAssessment)
        {
            ApplicationArea = All;
        }
        modify(ProfCompAssessment)
        {
            ApplicationArea = All;
        }
        modify(MethodCompAssessment)
        {
            ApplicationArea = All;
        }
        modify(SocialCompAssessment)
        {
            ApplicationArea = All;
        }
        modify(PersonalCompAssessment)
        {
            ApplicationArea = All;
        }
        modify(LeaderCompAssessment)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessControlActive)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessCompActive)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessCompWeighting)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessGoalActive)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessGoalWeighting)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessPotentActive)
        {
            ApplicationArea = All;
        }
        modify(PerformAssessPotentWeighting)
        {
            ApplicationArea = All;
        }
        modify(CompAssessProfessionActive)
        {
            ApplicationArea = All;
        }
        modify(CompAssessProfessionWeighting)
        {
            ApplicationArea = All;
        }
        modify(CompAssessMethodActive)
        {
            ApplicationArea = All;
        }
        modify(CompAssessMethodWeighting)
        {
            ApplicationArea = All;
        }
        modify(CompAssessSocialActive)
        {
            ApplicationArea = All;
        }
        modify(CompAssessSocialWeighting)
        {
            ApplicationArea = All;
        }
        modify(CompAssessPersonalActive)
        {
            ApplicationArea = All;
        }
        modify(CompAssessPersonalWeighting)
        {
            ApplicationArea = All;
        }
        modify(CompAssessLeadershipActive)
        {
            ApplicationArea = All;
        }
        modify(CompAssessLeadershipWeighting)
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
        GuApplServices.TMUserAccessCheck('P5056396');

        GrSetupTM.Get('1');

        Rec.Reset;
        Rec.FilterGroup(4);
        Rec.SetRange(Rec."Employee No.",GcEmplNo);
        Rec.FilterGroup(0);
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
        #2..8
        */
        //end;
}

