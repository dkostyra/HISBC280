pageextension 50448 HISpageextension50448 extends "Planning Lines/T"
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
        modify(Control7)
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

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 24).OnLookup".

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
        #11..45
            EmployeeFilter;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..48
        */
        //end;
    }

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetup2."GE/Filter Planning Lines" = GrSetup2."GE/Filter Planning Lines"::"Begin of Current Year" then begin
          SetRange("Date Filter",GrSetup."GE/Begin of Current Year",
            GuStdServices.TvGoYear(GrSetup."GE/End of Current Year",1,false,false));
        end else begin
          SetRange("Date Filter",GrSetup."GE/Begin of Current Period",
            GuStdServices.TvGoYear(GrSetup."GE/End of Current Year",1,false,false));
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetup2."GE/Filter Planning Lines" = GrSetup2."GE/Filter Planning Lines"::"Begin of Current Year" then begin
          SetRange("Date Filter",GrSetup."GE/Begin of Current Year",GuStdServices.TvGoYear(GrSetup."GE/End of Current Year",1,false,false));
        end else begin
          if GrSetup2."GE/Filter Planning Lines" = GrSetup2."GE/Filter Planning Lines"::"Begin of Current Period" then begin
            SetRange("Date Filter",GrSetup."GE/Begin of Current Period",GuStdServices.TvGoYear(GrSetup."GE/End of Current Year",1,false,false));
          end;
        end;
        */
        //end;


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
        GrSetup.Get('1');
        GrSetup2.Get('1');
        Reset;
        if GcEmplNo <> '' then begin
          FilterGroup(4);
          SetRange("No.",GcEmplNo);
          FilterGroup(0);
        end;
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

        #1..8
        */
        //end;
}

