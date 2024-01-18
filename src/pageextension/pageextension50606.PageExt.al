pageextension 50606 HISpageextension50606 extends "EmployeeList2/TM"
{
    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("Licence-Check")
        {
            ApplicationArea = All;
        }
        modify("Employment Date")
        {
            ApplicationArea = All;
        }
        modify("Leaving Date")
        {
            ApplicationArea = All;
        }
        modify("Date of Birth")
        {
            ApplicationArea = All;
        }
        modify(NationalityCode)
        {
            ApplicationArea = All;
        }
        modify("All Modules Inactive")
        {
            ApplicationArea = All;
        }
        modify("Department No.")
        {
            ApplicationArea = All;
        }
        modify("Department Description")
        {
            ApplicationArea = All;
        }
        modify("Division No.")
        {
            ApplicationArea = All;
        }
        modify("Division Description")
        {
            ApplicationArea = All;
        }
        modify("Activity No.")
        {
            ApplicationArea = All;
        }
        modify("Activity Description")
        {
            ApplicationArea = All;
        }
        modify("Company No.")
        {
            ApplicationArea = All;
        }
        modify("Company Description")
        {
            ApplicationArea = All;
        }
        modify("Pay Group No.")
        {
            ApplicationArea = All;
        }
        modify("Pay Group Description")
        {
            ApplicationArea = All;
        }
        modify("Group No. 1")
        {
            ApplicationArea = All;
        }
        modify("Group Description 1")
        {
            ApplicationArea = All;
        }
        modify("Group No. 2")
        {
            ApplicationArea = All;
        }
        modify("Group Description 2")
        {
            ApplicationArea = All;
        }
        modify("Group No. 3")
        {
            ApplicationArea = All;
        }
        modify("Group Description 3")
        {
            ApplicationArea = All;
        }
        modify(CurrentDimCodeDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescrDept1)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescr2Dept1)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action21113500150>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500151>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500152>")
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
        GuApplServices.TMUserAccessCheck('P5056835');

        GrSetupTM.Get('1');

        RecSetFilter;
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

