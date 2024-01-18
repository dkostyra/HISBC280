pageextension 50554 HISpageextension50554 extends "EmployeePropGroupSub/TM"
{
    layout
    {
        modify(PropertyGroupNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription2)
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
        modify(AssessmentScale1Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale2Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale3Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale4Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale5Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale6Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale7Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale8Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale9Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale10Def)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelNoDef)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelLineNoDef)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelDescrDef)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale1Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale2Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale3Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale4Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale5Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale6Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale7Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale8Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale9Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale10Ass)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelNoAss)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelLineNoAss)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelDescrAss)
        {
            ApplicationArea = All;
        }
        modify(AssessmentDeviatingMinus)
        {
            ApplicationArea = All;
        }
        modify(AssessmentNeutral)
        {
            ApplicationArea = All;
        }
        modify(AssessmentDeviatingPlus)
        {
            ApplicationArea = All;
        }
        modify(AssessmentFactor)
        {
            ApplicationArea = All;
        }
        modify(AssessmentPercentage)
        {
            ApplicationArea = All;
        }
        modify(AssessmentDefinition)
        {
            ApplicationArea = All;
        }
        modify(AssessmentComment)
        {
            ApplicationArea = All;
        }
        modify(AssessorType)
        {
            ApplicationArea = All;
        }
        modify(AssessorEmplNo)
        {
            ApplicationArea = All;
        }
        modify(AssessorEmplName)
        {
            ApplicationArea = All;
        }
        modify(AssessorDate)
        {
            ApplicationArea = All;
        }
        modify(AssessmentRequirementType)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelSource)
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


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.AssessmentLevelSource := Rec.AssessmentLevelSource::"Performance Assessment";

        LdFromDate := 0D;
        #4..15
        end;
        Rec.DimensionFromDate := LdFromDate;
        Rec.DimensionToDate := LdToDate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..18
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetupTM.Get('1');

        if UpperCase(UserId) <> '' then begin
        #4..337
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

        #1..340
        */
        //end;
}

