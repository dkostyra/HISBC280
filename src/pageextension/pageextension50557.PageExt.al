pageextension 50557 HISpageextension50557 extends "MatchEmplJobCGPPList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""MatchEmplJobCGPPList/TM"(Page 5056786)".

    layout
    {
        modify("Code 2")
        {
            ApplicationArea = All;
        }
        modify("Integer 1")
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify(ExceedingMustHave)
        {
            ApplicationArea = All;
        }
        modify(ExceedingNiceToHave)
        {
            ApplicationArea = All;
        }
        modify(FulfillingMustHave)
        {
            ApplicationArea = All;
        }
        modify(FulfillingNiceToHave)
        {
            ApplicationArea = All;
        }
        modify(GoingBelowMustHave)
        {
            ApplicationArea = All;
        }
        modify(GoingBelowNiceToHave)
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
        GuApplServices.TMUserAccessCheck('P5056786');

        GrSetupTM.Get('1');

        VarRecCreate;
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
        #2..5
        */
        //end;
}

