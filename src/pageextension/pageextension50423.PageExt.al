pageextension 50423 HISpageextension50423 extends "CompGoalPotStructElemList/TM"
{
    layout
    {
        modify(StructureNo)
        {
            ApplicationArea = All;
        }
        modify(StructureType)
        {
            ApplicationArea = All;
        }
        modify(CompGoalPotType)
        {
            ApplicationArea = All;
        }
        modify(CompetenceType)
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
        modify(RequirementProfileDescription)
        {
            ApplicationArea = All;
        }
        modify(Points)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action18>")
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


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.StructureType = 0 then begin
          Error(TgError001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..3
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056385');

        GrSetupTM.Get('1');

        Rec.FilterGroup(4);
        if GoRelatedInformation > 0 then begin
          Rec.SetRange(Rec.CompGoalPotType,GoRelatedInformation);
        end;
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
        #2..9
        */
        //end;
}

