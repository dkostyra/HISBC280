pageextension 50491 HISpageextension50491 extends "EmployeeChart/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeChart/TM"(Page 5056720)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeChart/TM"(Page 5056720)".

    layout
    {
        modify(GcDimensionCode)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDimensionValue)
        {
            ApplicationArea = All;
        }
        modify(GoFilterSupervisorType)
        {
            ApplicationArea = All;
        }
        modify(GbOnlyActiveRelations)
        {
            ApplicationArea = All;
        }
        modify(Code2)
        {
            ApplicationArea = All;
        }
        modify(Longtext1)
        {
            ApplicationArea = All;
        }
        modify(Date1)
        {
            ApplicationArea = All;
        }
        modify(Date2)
        {
            ApplicationArea = All;
        }
        modify(Longtext3)
        {
            ApplicationArea = All;
        }
        modify(Code3)
        {
            ApplicationArea = All;
        }
        modify(Longtext2)
        {
            ApplicationArea = All;
        }
        modify(Longtext4)
        {
            ApplicationArea = All;
        }
        modify(Longtext5)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action24>")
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


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056720');

        GrSetupTM.Get('1');

        Rec.SetRange(Rec.Number,1);
        if Rec.Find('-') then;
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

