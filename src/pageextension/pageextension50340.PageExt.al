pageextension 50340 HISpageextension50340 extends "Management-Info/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Management-Info/T"(Page 5056264)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Management-Info/T"(Page 5056264)".

    layout
    {
        modify(GdDate)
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
        modify("Longtext 1")
        {
            ApplicationArea = All;
        }
        modify("Remark 1")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 39).OnLookup".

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
        modify("<Action3>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500071)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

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
        GuStdServices.TvUserAccessCheck('F5056264');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..11
        end;

        VarRecCreate;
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
        #2..14
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //VarRecCreate

        GrEmployee.Reset;
        #4..23

        Rec.Reset;
        if Rec.Find('-') then begin
          repeat
            Rec.DeleteAll;
          until Rec.Next = 0;
        end;

        GiRecCount := 0;
        #33..893
        end;

        if Rec.Find('-') then;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
          Rec.DeleteAll;
        #30..896
        */
        //end;


        //Unsupported feature: Code Modification on "RecCountGet(PROCEDURE 1117700001)".

        //procedure RecCountGet();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //RecCountGet

        GiRecCount := GiRecCount + 1;
        exit(Format(GiRecCount + LiAddVal));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //RecCountGet

        LiAddVal := LiAddVal + 100000000;
        GiRecCount := GiRecCount + 1;
        exit(Format(GiRecCount + LiAddVal));
        */
        //end;
}

