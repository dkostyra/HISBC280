pageextension 50597 HISpageextension50597 extends "TempVisionCue/T"
{
    layout
    {
        modify(GiOpenAppl)
        {
            ApplicationArea = All;
        }
        modify(GiApprAppl)
        {
            ApplicationArea = All;
        }
        modify(GiRejectAppl)
        {
            ApplicationArea = All;
        }
        modify(GiOpenApplEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiApprApplEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiRejectApplEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiCanceledApplEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiNumCompanyEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiNumTotalEmpl)
        {
            ApplicationArea = All;
        }
        modify(GiOpenEntries)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Id) on "GfADApplMakeList(Variable 1000000022)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfADApplMakeList : 1000000022;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfADApplMakeList : 1000000030;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfADApplApproveList(Variable 1000000012)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfADApplApproveList : 1000000012;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfADApplApproveList : 1000000029;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfSoftTermCloc(Variable 1000000010)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfSoftTermCloc : 1000000010;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfSoftTermCloc : 1000000028;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfOpenEntries(Variable 1000000003)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfOpenEntries : 1000000003;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfOpenEntries : 1000000027;
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GdFrDate: Date;
        GdToDate: Date;
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';


        //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //begin
        /*
        RefreshApplications;
        RefreshEmployee;
        RefreshOpenEntries;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');

        GcEmplNo := '';
        #4..11
        RefreshApplications;
        RefreshEmployee;
        RefreshOpenEntries;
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

        #1..14
        */
        //end;


        //Unsupported feature: Code Modification on "RefreshApplications(PROCEDURE 1000000000)".

        //procedure RefreshApplications();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          GrEmplFieldLine.Reset;
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'WORKFLOWLINE');
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GcEmplNo);
          GrEmplFieldLine.SetFilter(GrEmplFieldLine."From Date",'>=%1',GrSetup."GE/Begin of Current Period");
          GrEmplFieldLine.SetRange(GrEmplFieldLine."W/Status Appl. Management",GrEmplFieldLine."W/Status Appl. Management"::Open);
          GiOpenAppl := GrEmplFieldLine.Count;

        #9..26
          GrATAppl.SetRange(GrATAppl."Status Appl. Management",GrATAppl."Status Appl. Management"::Cancelled);
          GiCanceledApplEmpl := GrATAppl.Count;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          GrEmplFieldLine.Reset;
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstWORKFLOWLINE);
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GcEmplNo);
          GrEmplFieldLine.SetFilter(GrEmplFieldLine."W/From Date",'>=%1',GrSetup."GE/Begin of Current Period");
        #6..29
        */
        //end;


        //Unsupported feature: Code Modification on "RefreshEmployee(PROCEDURE 1000000001)".

        //procedure RefreshEmployee();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiNumCompanyEmpl := 0;
        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Time Processing Inactive",false);
        if GrEmployee.Find('-') then begin
          repeat
            LbNot := false;
            if (GrEmployee."Employment Date" <> 0D) and
               (GrEmployee."Employment Date" > GrSetup."GE/End of Current Period") then begin
              LbNot := true;
            end;
            if (GrEmployee."Leaving Date" <> 0D) and
               (GrEmployee."Leaving Date" < GrSetup."GE/Begin of Current Period") then begin
              LbNot := true;
            end;
            if not LbNot then begin
              GiNumCompanyEmpl := GiNumCompanyEmpl + 1;
            end;
          until GrEmployee.Next = 0;
        end;

        GiNumTotalEmpl := 0;
        GrCompany.Reset;
        if GrCompany.Find('-') then begin
          repeat
            GrEmployee.ChangeCompany(GrCompany.Name);
            GrEmployee.Reset;
            GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
            GrEmployee.SetRange(GrEmployee."Time Processing Inactive",false);
            if GrEmployee.Find('-') then begin
              repeat
                LbNot := false;
                if (GrEmployee."Employment Date" <> 0D) and
                   (GrEmployee."Employment Date" > GrSetup."GE/End of Current Period") then begin
                  LbNot := true;
                end;
                if (GrEmployee."Leaving Date" <> 0D) and
                   (GrEmployee."Leaving Date" < GrSetup."GE/Begin of Current Period") then begin
                  LbNot := true;
                end;
                if not LbNot then begin
                  if not GvEmployee.Get(GrEmployee."No.") then begin
                    GvEmployee.Init;
                    GvEmployee."No." := GrEmployee."No.";
                    GvEmployee.Insert;
                    GvEmployee."ID No." := GrEmployee."ID No.";
                    GvEmployee.Name := GrEmployee.Name;
                    GvEmployee.Modify;
                    GiNumTotalEmpl := GiNumTotalEmpl + 1;
                  end else begin
                    GvEmployee.Reset;
                    GvEmployee.SetRange(GvEmployee."No.",GrEmployee."No.");
                    GvEmployee.SetRange(GvEmployee."ID No.",GrEmployee."ID No.");
                    GvEmployee.SetRange(GvEmployee.Name,GrEmployee.Name);
                    if not GvEmployee.Find('-') then begin
                      GiNumTotalEmpl := GiNumTotalEmpl + 1;
                    end;
                  end;
                end;
              until GrEmployee.Next = 0;
            end;
          until GrCompany.Next = 0;
        end;
        GrEmployee.ChangeCompany(CompanyName);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
            if GrEmployee.ChangeCompany(GrCompany.Name) then begin
              GrEmployee.Reset;
              GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
              GrEmployee.SetRange(GrEmployee."Time Processing Inactive",false);
              if GrEmployee.Find('-') then begin
                repeat
                  LbNot := false;
                  if (GrEmployee."Employment Date" <> 0D) and
                     (GrEmployee."Employment Date" > GrSetup."GE/End of Current Period") then begin
                    LbNot := true;
                  end;
                  if (GrEmployee."Leaving Date" <> 0D) and
                     (GrEmployee."Leaving Date" < GrSetup."GE/Begin of Current Period") then begin
                    LbNot := true;
                  end;
                  if not LbNot then begin
                    if not GvEmployee.Get(GrEmployee."No.") then begin
                      GvEmployee.Init;
                      GvEmployee."No." := GrEmployee."No.";
                      GvEmployee.Insert;
                      GvEmployee."ID No." := GrEmployee."ID No.";
                      GvEmployee.Name := GrEmployee.Name;
                      GvEmployee.Modify;
                      GiNumTotalEmpl := GiNumTotalEmpl + 1;
                    end else begin
                      GvEmployee.Reset;
                      GvEmployee.SetRange(GvEmployee."No.",GrEmployee."No.");
                      GvEmployee.SetRange(GvEmployee."ID No.",GrEmployee."ID No.");
                      GvEmployee.SetRange(GvEmployee.Name,GrEmployee.Name);
                      if not GvEmployee.Find('-') then begin
                        GiNumTotalEmpl := GiNumTotalEmpl + 1;
                      end;
                    end;
                  end;
                until GrEmployee.Next = 0;
              end;
        #61..64
        */
        //end;


        //Unsupported feature: Code Modification on "RefreshOpenEntries(PROCEDURE 1000000002)".

        //procedure RefreshOpenEntries();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiOpenEntries := 0;

        if GrSetup."GE/Number Days Open Entries" > 0 then begin
          if LdFrDate < GrSetup."GE/Begin of Current Period" then begin
            LdFrDate := GrSetup."GE/Begin of Current Period";
          end;
          LdToDate := Today - 1;

          GrEmployee.Reset;
          if GrEmployee.Find('-') then begin
            repeat
              LdFrDate := LdFrDate;
              LdToDate := LdToDate;
              LbLoop := false;
              if ((UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GrEmployee,false) = false)) or
                 (GrEmployee."All Modules Inactive" = true) or (GrEmployee."Time Processing Inactive" = true) or
                 ((GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdToDate)) or
                 ((GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < LdFrDate)) then begin
                LbLoop := true;
              end;
              if not LbLoop then begin
        #22..28
                GrTimePlan.Reset;
                GrTimePlan.SetRange(GrTimePlan."Employee No.",GrEmployee."No.");
                GrTimePlan.SetRange(GrTimePlan."Current Date",LdFrDate,LdToDate);
                GrTimePlan.SetRange(GrTimePlan."TP/Clocking Status",GrTimePlan."TP/Clocking Status"::Unfinished,GrTimePlan.
        "TP/Clocking Status"::
                Deviating);
                GrTimePlan.SetFilter(GrTimePlan."TP/Cause of Deviation",'<>%1','');

                GiOpenEntries := GiOpenEntries + GrTimePlan.Count;
              end;
            until GrEmployee.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          GdFrDate := Today - GrSetup."GE/Number Days Open Entries";
          if GdFrDate < GrSetup."GE/Begin of Current Period" then begin
            GdFrDate := GrSetup."GE/Begin of Current Period";
          end;
          GdToDate := Today - 1;
        #8..11
              LdFrDate := GdFrDate;
              LdToDate := GdToDate;
        #14..16
                 ((GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GdToDate)) or
                 ((GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GdFrDate)) then begin
        #19..31
                GrTimePlan.SetRange(GrTimePlan."TP/Clocking Status",GrTimePlan."TP/Clocking Status"::Unfinished,GrTimePlan."TP/Clocking Status"::Deviating);
        #35..41
        */
        //end;
}

