pageextension 50331 HISpageextension50331 extends "DimensionValueList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""DimensionValueList/TM"(Page 5056250)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""DimensionValueList/TM"(Page 5056250)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""DimensionValueList/TM"(Page 5056250)".

    layout
    {
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionDescription)
        {
            ApplicationArea = All;
        }
        modify(DimensionDescription2)
        {
            ApplicationArea = All;
        }
        modify(DimensionBlocked)
        {
            ApplicationArea = All;
        }
        modify(DimensionStructureType)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeStructure)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueStructure)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueStructureDescr)
        {
            ApplicationArea = All;
        }
        modify(DimensionOrgStructureInvisible)
        {
            ApplicationArea = All;
        }
        modify(DimensionCodeGrouping)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueGrouping)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueGroupingDescr)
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
        modify(DimensionProcessingType)
        {
            ApplicationArea = All;
        }
        modify(DimensionCurrHeadEmplNo)
        {
            ApplicationArea = All;
        }
        modify(DimensionCurrHeadEmplName)
        {
            ApplicationArea = All;
        }
        modify(DimensionCurrHeadStaInEmplNo)
        {
            ApplicationArea = All;
        }
        modify(DimensionCurrHeadStaInEmplName)
        {
            ApplicationArea = All;
        }
        modify(NumberOfDimUnitsPlanned)
        {
            ApplicationArea = All;
        }
        modify(NumberOfDimUnitsFilled)
        {
            ApplicationArea = All;
        }
        modify(NumberOfDimUnitsUnfilled)
        {
            ApplicationArea = All;
        }
        modify(NumberOfDimUnitsOverstaffed)
        {
            ApplicationArea = All;
        }
        modify(DimensionMainGroup)
        {
            Visible = false;
        }
        addafter(DimensionOrgStructureInvisible)
        {
            field(HISDimensionMainGroup; DimensionMainGroup)
            {
                ApplicationArea = All;
                Caption = 'Dimension Main Group';
            }
        }
    }
    actions
    {
        modify("<Action22>")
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
        GuApplServices.TMUserAccessCheck('P5056250');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');
        */
        //end;
}

