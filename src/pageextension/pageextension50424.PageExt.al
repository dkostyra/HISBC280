pageextension 50424 HISpageextension50424 extends "Time Account Graphical/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Account Graphical/T"(Page 5056390)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Account Graphical/T"(Page 5056390)".

    layout
    {
        modify(GoSelectReport)
        {
            ApplicationArea = All;
        }
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GoSelectStatistics)
        {
            ApplicationArea = All;
        }
        modify(GoSelectAbsDay)
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDepartment)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDivision)
        {
            ApplicationArea = All;
        }
        modify(GtFilterActivity)
        {
            ApplicationArea = All;
        }
        modify(GtFilterComp)
        {
            ApplicationArea = All;
        }
        modify(GtFilterPayGroup)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup1)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup2)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup3)
        {
            ApplicationArea = All;
        }
        modify(GtFilterTimeObj)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 19).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GuStdServices.TvMultiUserCheck then begin
          LiCount := 0;
          GvEmployee.Reset;
          if GvEmployee.Find('-') then begin
            repeat
              GvEmployee.DeleteAll;
            until GvEmployee.Next = 0;
          end;
          GrEmployee1.Reset;
          GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
        #11..44
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..47
        */
        //end;
    }
    actions
    {
        modify("<Action5>")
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
        GuStdServices.TvUserAccessCheck('F5056390');

        GrSetup.Get('1');
        GdFrDate := GrSetup."GE/Begin of Current Period";
        GdToDate := GrSetup."GE/End of Current Period";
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


        //Unsupported feature: Code Modification on "TopTenCreate(PROCEDURE 1)".

        //procedure TopTenCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Reset;
        if GtFilterEmployee <> '' then
          SetFilter("No.",GtFilterEmployee);
        #4..22

        GvVarRec.Reset;
        if GvVarRec.Find('-') then begin
          repeat
            GvVarRec.DeleteAll;
          until GvVarRec.Next = 0;
        end;
        GvVarRec.SetCurrentKey(GvVarRec."Decimal 1",GvVarRec."Code 1");

        #32..205
        end;

        GwWindowCompare.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
          GvVarRec.DeleteAll;
        #29..208
        */
        //end;


        //Unsupported feature: Code Modification on "CompareCreate(PROCEDURE 2)".

        //procedure CompareCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Reset;
        if GtFilterEmployee <> '' then
          SetFilter("No.",GtFilterEmployee);
        #4..21

        GvVarRec.Reset;
        if GvVarRec.Find('-') then begin
          repeat
            GvVarRec.DeleteAll;
          until GvVarRec.Next = 0;
        end;

        GwWindowCompare.Open(TgField001 + TgField002 + TgField003);
        #31..252
        end;

        GwWindowCompare.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..24
          GvVarRec.DeleteAll;
        #28..255
        */
        //end;
}

