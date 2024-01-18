pageextension 50503 HISpageextension50503 extends "PropertyGroupSub/TM"
{
    layout
    {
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
        GrSetupTM.Get('1');

        GbAssessmentScale1 := true;
        #4..125
          GbAssessmentLevelLineNo := false;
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

        #1..128
        */
        //end;
}

