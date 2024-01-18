pageextension 50422 HISpageextension50422 extends "Balances Query/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Balances Query/T"(Page 5056384)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Balances Query/T"(Page 5056384)".

    layout
    {
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GbSortEmpl)
        {
            ApplicationArea = All;
        }
        modify(GbOutputQuery)
        {
            ApplicationArea = All;
        }
        modify(GcTimeAccNo)
        {
            ApplicationArea = All;
        }
        modify(GnMinVal)
        {
            ApplicationArea = All;
        }
        modify(GnMaxVal)
        {
            ApplicationArea = All;
        }
        modify(GnQueryGreenMin)
        {
            ApplicationArea = All;
        }
        modify(GnQueryGreenMax)
        {
            ApplicationArea = All;
        }
        modify(GnQueryYellMin)
        {
            ApplicationArea = All;
        }
        modify(GnQueryYellMax)
        {
            ApplicationArea = All;
        }
        modify(GnQueryRedMin)
        {
            ApplicationArea = All;
        }
        modify(GnQueryRedMax)
        {
            ApplicationArea = All;
        }
        modify("Longtext 5")
        {
            ApplicationArea = All;
        }
        modify("Decimal 5")
        {
            ApplicationArea = All;
        }
        modify("Code 5")
        {
            ApplicationArea = All;
        }
        modify("Longtext 6")
        {
            ApplicationArea = All;
        }
        modify("Decimal 6")
        {
            ApplicationArea = All;
        }
        modify("Code 6")
        {
            ApplicationArea = All;
        }
        modify("Longtext 7")
        {
            ApplicationArea = All;
        }
        modify("Decimal 7")
        {
            ApplicationArea = All;
        }
        modify("Code 7")
        {
            ApplicationArea = All;
        }
        modify("Longtext 8")
        {
            ApplicationArea = All;
        }
        modify("Decimal 8")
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

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 30).OnLookup".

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
        modify("<Action23>")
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
        GuStdServices.TvUserAccessCheck('F5056384');

        GrSetup.Get('1');
        GdFrDate := GrSetup."GE/Begin of Current Period";
        #5..12
        GnQueryYellMax := GrSetup."GE/Lights yellow/Maximum";
        GnQueryRedMin := GrSetup."GE/Lights red/Minimum";
        GnQueryRedMax := GrSetup."GE/Lights red/Maximum";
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
        #2..15
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowVarRec.Open(TgField001 + TgField002);

        Rec.Reset;
        if Rec.Find('-') then begin
          repeat
            Rec.DeleteAll;
          until Rec.Next = 0;
        end;

        GrEmployee.Reset;
        #11..163

        if Rec.Find('-') then;
        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          Rec.DeleteAll;
        #8..166
        */
        //end;
}

