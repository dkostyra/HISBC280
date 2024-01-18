pageextension 50366 HISpageextension50366 extends "DimensionValueCard/TM"
{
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
        modify(DimensionMainGroup)
        {
            Visible = false;
        }
        addafter(General)
        {
            group("HISTalent Management")
            {
                Caption = 'Talent Management';
            }
        }
        addafter(DimensionOrgStructureInvisible)
        {
            field(HISDimensionMainGroup; DimensionMainGroup)
            {
                ApplicationArea = All;
                Caption = 'Dimension Main Group';
            }
        }
        addafter(General)
        {
            group("HISTime Management")
            {
                Caption = 'Time Management';
                field("HISKey Reference No."; "Key Reference No.")
                {
                    ApplicationArea = All;
                    Caption = 'Key Reference No.';
                }
                field("HISOutput Export Presence"; "Output Export Presence")
                {
                    ApplicationArea = All;
                    Caption = 'Output Export Presence';
                }
                field("HISMinimum Capacity"; "Minimum Capacity")
                {
                    ApplicationArea = All;
                    Caption = 'Minimum Capacity';
                }
            }
            group(HISDepartment)
            {
                Caption = 'Department';
                field("HISTerminal Entry"; "Terminal Entry")
                {
                    ApplicationArea = All;
                    Caption = 'Terminal Entry';
                }
            }
            group(HISActivity)
            {
                Caption = 'Activity';
                field("HISEmployee-Demand Main-Activity"; "Employee-Demand Main-Activity")
                {
                    ApplicationArea = All;
                    Caption = 'Employee-Demand Main-Activity';
                }
                field("HISStatus Shift Classification"; "Status Shift Classification")
                {
                    ApplicationArea = All;
                    Caption = 'Status Shift Classification';
                }
                field(HISQualification; Qualification)
                {
                    ApplicationArea = All;
                    Caption = 'Qualification';
                }
                field("HISStatus Qualified"; "Status Qualified")
                {
                    ApplicationArea = All;
                    Caption = 'Status Qualified';
                }
            }
            group("HISPay Group")
            {
                Caption = 'Pay Group';
                field("HISBegin current Period"; "Begin current Period")
                {
                    ApplicationArea = All;
                }
                field("HISEnd current Period"; "End current Period")
                {
                    ApplicationArea = All;
                }
                field("Enter Period Date + 1"; "Enter Period Date + 1")
                {
                    ApplicationArea = All;
                }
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
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action20>"(Action 1113500008).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecordCounter := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrEmployee.Reset;
        #14..191
        end else begin
          Message(TgText001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrVarRec.DeleteAll;
        #11..194
        */
        //end;
    }


    //Unsupported feature: Property Modification (TextConstString) on "TgError001(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError001 : DEU=Datensatz kann nicht angelegt werden, da kein Code 2 erfasst wurde;ENU=Record cannot be created without Code 2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError001 : DEU=Datensatz kann nicht angelegt werden, da kein Dimensionswert erfasst wurde;ENU=Record cannot be created without Dimension Value;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgError002(Variable 1113500014)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgError002 : DEU=Ungültige Struktur für Dimensionscode/Wert %1 %2 und Referenz %3 %4;ENU=Invalid structure for dimension code/value %1 %2 and reference %3 %4;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgError002 : DEU=Ungültige Struktur für Dimension Code/Wert %1 %2 und Referenz %3 %4;ENU=Invalid structure for dimension code/value %1 %2 and reference %3 %4;
    //Variable type has not been exported.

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
        GuApplServices.TMUserAccessCheck('P5056303');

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

