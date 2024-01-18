pageextension 50456 HISpageextension50456 extends "Annual Time Account Overview/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Annual Time Account Overview/T"(Page 5056500)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Annual Time Account Overview/T"(Page 5056500)".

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
        modify(GoSelectOrgForm)
        {
            ApplicationArea = All;
        }
        modify(GcTAGroupNo)
        {
            ApplicationArea = All;
        }
        modify(GcPreHoliday)
        {
            ApplicationArea = All;
        }
        modify(GiDaysWeek)
        {
            ApplicationArea = All;
        }
        modify(GbInclAllModDea)
        {
            ApplicationArea = All;
        }
        modify(GbInclProcDea)
        {
            ApplicationArea = All;
        }
        modify(GbInclInOut)
        {
            ApplicationArea = All;
        }
        modify(GbInOutInnerOut)
        {
            ApplicationArea = All;
        }
        modify(GbWorkDaysWE)
        {
            ApplicationArea = All;
        }
        modify(GbWorkDaysFE)
        {
            ApplicationArea = All;
        }
        modify(GbSortEmpl)
        {
            ApplicationArea = All;
        }
        modify(GbOnlyMovement)
        {
            ApplicationArea = All;
        }
        modify("Code 2")
        {
            ApplicationArea = All;
        }
        modify("Longtext 1")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 1")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 2")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 3")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 4")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 5")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 6")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 7")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 8")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 9")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 10")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 11")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 12")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 13")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 14")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 15")
        {
            ApplicationArea = All;
        }
        modify("Code 3")
        {
            ApplicationArea = All;
        }
        modify("Code 4")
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

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 27).OnLookup".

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
        modify("<Action65>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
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
        GuStdServices.TvUserAccessCheck('F5056500');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..16
        GoSelectOrgForm := GoSelectOrgForm::Personal;
        GcTAGroupNo := '10';
        TAGroupRead(GcTAGroupNo);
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
        #2..19
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowVarRec.Open(TgField001 + TgField002);

        GcGroupWord := '';
        GbFirstRun := true;

        Rec.Reset;
        if Rec.Find('-') then begin
          repeat
            Rec.DeleteAll;
          until Rec.Next = 0;
        end;

        GiDaysWeek := GiDaysWeekDef;
        #14..322

        if Rec.Find('-') then;
        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          Rec.DeleteAll;
        #11..325
        */
        //end;
}

