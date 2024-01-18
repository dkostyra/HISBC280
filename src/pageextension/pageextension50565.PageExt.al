pageextension 50565 HISpageextension50565 extends "EmployeeToDoCard/TM"
{
    Caption = 'Employee To-Do''s Card';
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(ProcessingType)
        {
            ApplicationArea = All;
        }
        modify(FromDate)
        {
            ApplicationArea = All;
        }
        modify(ToDate)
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
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplGroupNo)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplGroupDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "ToBeFinishedEmplGroupDescr(Control 1000000015)".

            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplNo)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplName)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedDate)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedTime)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplGroupNo)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplGroupDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "FinishedEmplGroupDescr(Control 1000000009)".

            ApplicationArea = All;
        }
        modify(FinishedEmplNo)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplName)
        {
            ApplicationArea = All;
        }
        modify(Finished)
        {
            ApplicationArea = All;
        }
        modify(FinishedDate)
        {
            ApplicationArea = All;
        }
        modify(FinishedTime)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoNo)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoDescr)
        {
            ApplicationArea = All;
        }
        modify(RCCockpitToDoLineNo)
        {
            ApplicationArea = All;
        }
        modify(RCCockpitToDoLineDescription)
        {
            ApplicationArea = All;
        }
        modify(RCCockpitToDoLineDescription2)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateType)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDatePriority)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateCheck)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateYears)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateComment)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyType)
        {
            ApplicationArea = All;
        }
        modify(RCPropertySubType)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyPriority)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyDateCheck)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyComment)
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
        GuApplServices.TMUserAccessCheck('P5056794');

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

        //Unsupported feature: Property Deletion (InsertAllowed).

}

