pageextension 50359 HISpageextension50359 extends "PeriodEnd/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""PeriodEnd/TM"(Page 5056296)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""PeriodEnd/TM"(Page 5056296)".

    layout
    {
        modify(BeginOfCurrentPeriod)
        {
            ApplicationArea = All;
        }
        modify(EndOfCurrentPeriod)
        {
            ApplicationArea = All;
        }
        modify(BeginOfCurrentYear)
        {
            ApplicationArea = All;
        }
        modify(EndOfCurrentYear)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action13>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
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
        GuApplServices.TMUserAccessCheck('P5056296');

        GrSetupTM.Get('1');

        GdFrDat := GrSetupTM.BeginOfCurrentPeriod;
        GdToDat := GrSetupTM.EndOfCurrentPeriod;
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
        #2..6
        */
        //end;
}

