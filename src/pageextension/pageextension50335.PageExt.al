pageextension 50335 HISpageextension50335 extends "Terminal Allocations Card/T"
{

    //Unsupported feature: Property Modification (PageType) on ""Terminal Allocations Card/T"(Page 5056254)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Terminal Allocations Card/T"(Page 5056254)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Terminal Allocations Card/T"(Page 5056254)".

    layout
    {
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GtName)
        {
            ApplicationArea = All;
        }
        modify(GbEmplAllDea)
        {
            ApplicationArea = All;
        }
        modify(GbEmplTRDea)
        {
            ApplicationArea = All;
        }
        modify(GbEmplTPDea)
        {
            ApplicationArea = All;
        }
        modify(GbAllDea)
        {
            ApplicationArea = All;
        }
        modify(GbTGDea)
        {
            ApplicationArea = All;
        }
        modify(GbTPDea)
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
        modify(GcTerminal1)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap1)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus1)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal2)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap2)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus2)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal3)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap3)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus3)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal4)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap4)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus4)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal5)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap5)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus5)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal6)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap6)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus6)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal7)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap7)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus7)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal8)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap8)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus8)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal9)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap9)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus9)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal10)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap10)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus10)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal11)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap11)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus11)
        {
            ApplicationArea = All;
        }
        modify(GcTerminal12)
        {
            ApplicationArea = All;
        }
        modify(GtTimeLap12)
        {
            ApplicationArea = All;
        }
        modify(GbDelStatus12)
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
        #11..50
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
        #8..53
        */
        //end;
    }
    actions
    {
        modify("<Action57>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Save")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Append")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Create Allocations in Terminal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Delete Allocations in Terminal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("D&elete Allocations in Data Base")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Transfer Employee Data")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500023)".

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
        TgConstTERMINALS: Label 'TERMINALS';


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
        GuStdServices.TvUserAccessCheck('F5056254');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..26
        if GcEmplNo <> '' then begin
          EmplRead(GcEmplNo);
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
        #2..29
        */
        //end;


        //Unsupported feature: Code Modification on "TerminalCreate(PROCEDURE 1)".

        //procedure TerminalCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmployee.Reset;
        if GtFilterEmployee <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
        #4..52
                LiLineNo := 10000;
                GrEmplFieldLine.Reset;
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TERMINALS');
                if GrEmplFieldLine.Find('+') then begin
                  repeat
                    LiLineNo := GrEmplFieldLine."Line No." + 10000;
                  until GrEmplFieldLine.Next = 0;
                end;
                GrEmplFieldLine.Reset;
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TERMINALS');
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Terminal No.",PcTerminal);
                if not GrEmplFieldLine.Find('-') then begin
                  GrEmplFieldLine.Init;
                  GrEmplFieldLine."Employee No." := GrEmployee."No.";
                  GrEmplFieldLine."Empl. Field No." := 'TERMINALS';
                  GrEmplFieldLine."Line No." := LiLineNo;
                  GrEmplFieldLine.Insert;
                  GrEmplFieldLine."Terminal No." := PcTerminal;
        #73..84
          until GrEmployee.Next = 0;
        end;
        GrEmployee.Reset;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..55
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstTERMINALS);
                if GrEmplFieldLine.FindLast then begin
        #58..63
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstTERMINALS);
        #65..68
                  GrEmplFieldLine."Empl. Field No." := TgConstTERMINALS;
        #70..87
        */
        //end;


        //Unsupported feature: Code Modification on "TerminalDelete(PROCEDURE 3)".

        //procedure TerminalDelete();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmployee.Reset;
        if GtFilterEmployee <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
        #4..28
            if not LbLoop then begin
              GrEmplFieldLine.Reset;
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TERMINALS');
              if PcTerminal <> '' then begin
                GrEmplFieldLine.SetRange(GrEmplFieldLine."Terminal No.",PcTerminal);
              end;
        #36..42
          until GrEmployee.Next = 0;
        end;
        GrEmployee.Reset;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..31
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstTERMINALS);
        #33..45
        */
        //end;


        //Unsupported feature: Code Modification on "DatabaseDelete(PROCEDURE 4)".

        //procedure DatabaseDelete();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmployee.Reset;
        if GtFilterEmployee <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
        #4..28
            if not LbLoop then begin
              GrEmplFieldLine.Reset;
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TERMINALS');
              if GrEmplFieldLine.Find('-') then begin
                repeat
                  GrEmplFieldLine.DeleteAll;
                until GrEmplFieldLine.Next = 0;
              end;
            end;
          until GrEmployee.Next = 0;
        end;
        GrEmployee.Reset;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..31
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstTERMINALS);
              if GrEmplFieldLine.Find('-') then begin
                GrEmplFieldLine.DeleteAll;
        #37..41
        */
        //end;


        //Unsupported feature: Code Modification on "EmplRead(PROCEDURE 6)".

        //procedure EmplRead();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrEmployee.Get(PcEmplNo) then begin
          GtName := GrEmployee.Name;
          GbEmplAllDea := GrEmployee."All Modules Inactive";
          GbEmplTRDea := GrEmployee."Terminal Acquisition Inactive";
          GbEmplTPDea := GrEmployee."Time Processing Inactive";
          LiI := 0;
          GrEmplFieldLine.Reset;
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",PcEmplNo);
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TERMINALS');
          if GrEmplFieldLine.Find('-') then begin
            repeat
              LiI := LiI + 1;
        #13..86
            until GrEmplFieldLine.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstTERMINALS);
        #10..89
        */
        //end;
}

