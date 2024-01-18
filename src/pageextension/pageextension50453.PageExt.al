pageextension 50453 HISpageextension50453 extends "EmployeeApplSelectList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""EmployeeApplSelectList/TM"(Page 5056428)".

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
        modify(Executive)
        {
            ApplicationArea = All;
        }
        modify(ProcessingStatus)
        {
            ApplicationArea = All;
        }
        modify(EmployeeStatus)
        {
            ApplicationArea = All;
        }
        modify(CurrentJobNo)
        {
            ApplicationArea = All;
        }
        modify(CurrentJobDescr)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimCodeDept)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDept)
        {
            ApplicationArea = All;
        }
        modify(CurrentDimValueDescrDept)
        {
            ApplicationArea = All;
        }
        modify(Street)
        {
            ApplicationArea = All;
        }
        modify("Post Code")
        {
            ApplicationArea = All;
        }
        modify(City)
        {
            ApplicationArea = All;
        }
        modify("Employment Date")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500106>")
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
        GuApplServices.TMUserAccessCheck('P5056428');

        GrSetupTM.Get('1');

        #5..135
        FilterGroup(0);

        Rec.SetRange(Rec."All Modules Inactive",false);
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
        #2..138
        */
        //end;
}

