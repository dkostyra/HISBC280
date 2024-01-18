pageextension 50546 HISpageextension50546 extends "JobDescrPropGroupSub/TM"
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
        modify(AssessmentScale1)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale2)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale3)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale4)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale5)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale6)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale7)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale8)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale9)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale10)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelNo)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(AssessmentRequirementType)
        {
            ApplicationArea = All;
        }
        modify(Points)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelSource)
        {
            ApplicationArea = All;
        }
        modify(AssessmentComment)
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
        Rec.AssessmentLevelSource := Rec.AssessmentLevelSource::"Job Description Evaluation Target";

        LdFromDate := 0D;
        #4..16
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

        #1..19
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetupTM.Get('1');

        GbPropertyDescr := true;
        #4..138
        if GrSetupTM.AssessmentLevelDescrInactive then begin
          GbAssessmentLevelDescr := false;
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

        #1..141
        */
        //end;
}

