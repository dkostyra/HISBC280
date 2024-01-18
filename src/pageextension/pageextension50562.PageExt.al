pageextension 50562 HISpageextension50562 extends "MatchJobEmplCGPGroupSub/TM"
{
    layout
    {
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
        modify(StructureNo1)
        {
            ApplicationArea = All;
        }
        modify(Structure1Description)
        {
            ApplicationArea = All;
        }
        modify(Structure1Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo2)
        {
            ApplicationArea = All;
        }
        modify(Structure2Description)
        {
            ApplicationArea = All;
        }
        modify(Structure2Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo3)
        {
            ApplicationArea = All;
        }
        modify(Structure3Description)
        {
            ApplicationArea = All;
        }
        modify(Structure3Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo4)
        {
            ApplicationArea = All;
        }
        modify(Structure4Description)
        {
            ApplicationArea = All;
        }
        modify(Structure4Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo5)
        {
            ApplicationArea = All;
        }
        modify(Structure5Description)
        {
            ApplicationArea = All;
        }
        modify(Structure5Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo6)
        {
            ApplicationArea = All;
        }
        modify(Structure6Description)
        {
            ApplicationArea = All;
        }
        modify(Structure6Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo7)
        {
            ApplicationArea = All;
        }
        modify(Structure7Description)
        {
            ApplicationArea = All;
        }
        modify(Structure7Description2)
        {
            ApplicationArea = All;
        }
        modify(StructureNo8)
        {
            ApplicationArea = All;
        }
        modify(Structure8Description)
        {
            ApplicationArea = All;
        }
        modify(Structure8Description2)
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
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
        modify(MatchJobDescriptionNo)
        {
            ApplicationArea = All;
        }
        modify(MatchJobDescriptionLineNo)
        {
            ApplicationArea = All;
        }
        modify(MatchJobDescriptionDescr)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale1Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale2Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale3Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale4Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale5Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale6Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale7Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale8Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale9Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentScale10Match)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelNoMatch)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelLineNoMatch)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelDescrMatch)
        {
            ApplicationArea = All;
        }
        modify(AssessmentDeviatingMinusMatch)
        {
            ApplicationArea = All;
        }
        modify(AssessmentNeutralMatch)
        {
            ApplicationArea = All;
        }
        modify(AssessmentDeviatingPlusMatch)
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

        GbStructureLevelNo_1 := true;
        #4..285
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

        #1..288
        */
        //end;
}

