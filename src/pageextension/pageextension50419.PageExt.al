pageextension 50419 HISpageextension50419 extends "Open Entries/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Open Entries/T"(Page 5056381)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Open Entries/T"(Page 5056381)".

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
        modify(GbDevCause)
        {
            ApplicationArea = All;
        }
        modify(GbSortEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiNumUnfDev)
        {
            ApplicationArea = All;
        }
        modify(GbUnfinished)
        {
            ApplicationArea = All;
        }
        modify(GbDeviating)
        {
            ApplicationArea = All;
        }
        modify(GbOK)
        {
            ApplicationArea = All;
        }
        modify(GbProcessed)
        {
            ApplicationArea = All;
        }
        modify(GbManual)
        {
            ApplicationArea = All;
        }
        modify("<Pers-Nr.>")
        {
            ApplicationArea = All;
        }
        modify("Longtext 1")
        {
            ApplicationArea = All;
        }
        modify("Date 1")
        {
            ApplicationArea = All;
        }
        modify("Longtext 2")
        {
            ApplicationArea = All;
        }
        modify("Remark 1")
        {
            ApplicationArea = All;
        }
        modify("Remark 2")
        {
            ApplicationArea = All;
        }
        modify("Boolean 1")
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
        modify(GbTPUnpairComLea)
        {
            ApplicationArea = All;
        }
        modify(GbTPUnpairErrand)
        {
            ApplicationArea = All;
        }
        modify(GbTPUnpairBreak)
        {
            ApplicationArea = All;
        }
        modify(GbTPUnpairInfo)
        {
            ApplicationArea = All;
        }
        modify(GbTPIllogicalComLea)
        {
            ApplicationArea = All;
        }
        modify(GbTPExceedTimeAcc)
        {
            ApplicationArea = All;
        }
        modify(GbTPEqualMissPre)
        {
            ApplicationArea = All;
        }
        modify(GbTPDeptInvalid)
        {
            ApplicationArea = All;
        }
        modify(GbTPFDCInvalid)
        {
            ApplicationArea = All;
        }
        modify(GbTPFDCIllogical)
        {
            ApplicationArea = All;
        }
        modify(GbTPCASEProc)
        {
            ApplicationArea = All;
        }
        modify(GcTPCASEProcedur)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 25).OnLookup".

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
        modify("<Action30>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action31>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action30>"(Action 1113500002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrEmployee.Get(Rec."Code 2") then begin
          LcCurrentRec := Rec."Code 1";
          Clear(GfTimeProcessing);
          GfTimeProcessing.Def(GrEmployee."No.",Rec."Date 1",true,false);
          GfTimeProcessing.RunModal;
          VarRecCreate;

          if Rec.Get(LcCurrentRec) then;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          GfTimeProcessing.Def1(GrEmployee."No.",Rec."Date 1",true,false);
        #5..9
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GfTimeProcessing(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfTimeProcessing : "Time Processing/T .NET";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfTimeProcessing : "Time Processing/T JS";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Subtype) on "GfEmployeePlan(Variable 1000000000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfEmployeePlan : "Employee Planning/T .NET";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfEmployeePlan : "Employee Planning/T JS";
    //Variable type has not been exported.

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
        GuStdServices.TvUserAccessCheck('F5056381');

        GrSetup.Get('1');
        GdFrDate := GrSetup."GE/Begin of Current Period";
        GdToDate := Today - 1;
        GbUnfinished := true;
        GbDeviating := true;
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
        #2..7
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

        GiRecCount := 100000;
        #11..196
        end;
        if Rec.Find('-') then;
        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          Rec.DeleteAll;
        #8..199
        */
        //end;
}

