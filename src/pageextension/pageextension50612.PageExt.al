pageextension 50612 HISpageextension50612 extends "AssessmentCGPGroupSub/TM"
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
        modify(AssessmentComplete)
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
        if GrSetupTM.PerformAssessLookupCompGoalPot then begin
          Rec.CalcFields(Rec.Type);
        #4..35
        Rec.AssessorType := Rec.AssessorType::Self;
        Rec.AssessorEmplNo := Rec."Employee No.";
        Rec.CalcFields(AssessorEmplName);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..38
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetupTM.Get('1');

        GbStructureLevelNo_1 := true;
        #4..522

        Rec.CalcFields(Rec.Structure1Description);
        Rec.CalcFields(Rec.Structure1Description2);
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

        #1..525
        */
        //end;
}

