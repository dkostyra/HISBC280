pageextension 50418 HISpageextension50418 extends "Presence Time List/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Presence Time List/T"(Page 5056380)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Presence Time List/T"(Page 5056380)".

    layout
    {
        modify(GdDate)
        {
            ApplicationArea = All;
        }
        modify(GoSelectOutput)
        {
            ApplicationArea = All;
        }
        modify(GbSortEmpl)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDayObj)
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
        modify("Boolean 4")
        {
            ApplicationArea = All;
        }
        modify("Clocking 5")
        {
            ApplicationArea = All;
        }
        modify("Clocking 6")
        {
            ApplicationArea = All;
        }
        modify("Clocking 1")
        {
            ApplicationArea = All;
        }
        modify("Clocking 2")
        {
            ApplicationArea = All;
        }
        modify("Clocking 3")
        {
            ApplicationArea = All;
        }
        modify("Clocking 4")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 1")
        {
            ApplicationArea = All;
        }
        modify("Boolean 2")
        {
            ApplicationArea = All;
        }
        modify("Boolean 3")
        {
            ApplicationArea = All;
        }
        modify("Date 1")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 2")
        {
            ApplicationArea = All;
        }
        modify(KostBuchung)
        {
            ApplicationArea = All;
        }
        modify(KostEingabe)
        {
            ApplicationArea = All;
        }
        modify(AuftragBuchung)
        {
            ApplicationArea = All;
        }
        modify(AuftragEingabe)
        {
            ApplicationArea = All;
        }
        modify(ArbeitsgangEingabe)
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

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 66).OnLookup".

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
        addafter(GtFilterDayObj)
        {
            field("<GiEmplTotal>"; GiEmplTotal)
            {
                ApplicationArea = All;
                Caption = 'Employee Total';
                Editable = false;
            }
            field("<GiEmplPresent>"; GiEmplPresent)
            {
                ApplicationArea = All;
                Caption = 'Employee Present';
                Editable = false;
            }
        }
    }
    actions
    {
        modify("<Action124>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action125>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action33>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        moveafter("<Action1113500002>"; "<Action125>")
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500008)".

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
        GiEmplTotal: Integer;
        GiEmplPresent: Integer;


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
        GuStdServices.TvUserAccessCheck('F5056380');

        GrSetup.Get('1');
        GdDate := Today;
        #5..8
            GbPreTableAccessAll := GrUserLine."Pre-Board Access all Empl.";
          end;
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
        #2..11
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowVarRec.Open(TgField001 + TgField002);

        if GbEmplInfo then begin
        #4..7
          end;
        end;

        Rec.Reset;
        if Rec.Find('-') then begin
          repeat
            Rec.DeleteAll;
          until Rec.Next = 0;
        end;

        GiRecCount := 100000;
        #19..320
                end;
              end;
              if LbInsert then begin
                GiRecCount := GiRecCount + 1;
                Rec.Init;
                Rec."Code 1" := Format(GiRecCount);
        #327..352
        end;
        if Rec.Find('-') then;
        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        Clear(GiEmplTotal);
        Clear(GiEmplPresent);

        Rec.Reset;
        if Rec.Find('-') then begin
          Rec.DeleteAll;
        #16..323
                if LbPresent then begin
                  GiEmplPresent := GiEmplPresent + 1;
                end;
                GiEmplTotal := GiEmplTotal + 1;

        #324..355
        */
        //end;
}

