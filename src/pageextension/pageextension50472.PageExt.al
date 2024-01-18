pageextension 50472 HISpageextension50472 extends "Create Absences Appl./T"
{
    // DS01 30.10.2020 Anpassungen bzgl. Agiles Vertreter
    // DS02 16.11.2020 Neues Feld im Zeitkonto bzgl. Abfrage Heiligabend/Silvester
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-11-03  stw     1116         Agiles Substitute should not be mandatory
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("From Date")
        {
            ApplicationArea = All;
        }
        modify("To Date")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA No. Workflow")
        {
            ApplicationArea = All;
        }
        modify("TA Desc. Workflow")
        {
            ApplicationArea = All;
        }
        modify("TA Value Workflow")
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify("Entry Date")
        {
            ApplicationArea = All;
        }
        modify("Entry Time")
        {
            ApplicationArea = All;
        }
        modify("Created by User No.")
        {
            ApplicationArea = All;
        }
        modify("Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify(GnBalTotal)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVac)
        {
            Caption = 'Standard Vacation';
            ApplicationArea = All;
        }
        modify(GnTarifVacCarFwd)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVacTaken)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVacPlanned)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVacAppl)
        {
            ApplicationArea = All;
        }
        modify(GnRemVacPlanned)
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 1")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 1")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 2")
        {

            //Unsupported feature: Property Modification (ImplicitType) on ""Stand-In Name 2"(Control 1113500030)".

            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 2")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 2")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 1")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 1")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 1")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 2")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 2")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 2")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 3")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 3")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 3")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 3")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 3")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 3")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 4")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 4")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 4")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 4")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 4")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 4")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 3")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 3")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 3")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 3")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 3")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 3")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 4")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 4")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 4")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 4")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 4")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 4")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 5")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 5")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 5")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 5")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 5")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 5")
        {
            ApplicationArea = All;
        }
        modify("Stand-In No. 6")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Name 6")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation y 6")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Confirmation n 6")
        {
            ApplicationArea = All;
        }
        modify("Comment on Stand-In 6")
        {
            ApplicationArea = All;
        }
        modify("Stand-In Date 6")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 5")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 5")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 5")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 5")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 5")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 5")
        {
            ApplicationArea = All;
        }
        modify("Superior No. 6")
        {
            ApplicationArea = All;
        }
        modify("Superior Name 6")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation y 6")
        {
            ApplicationArea = All;
        }
        modify("Superior Confirmation n 6")
        {
            ApplicationArea = All;
        }
        modify("Comment on Superior 6")
        {
            ApplicationArea = All;
        }
        modify("Superior Date 6")
        {
            ApplicationArea = All;
        }


        //Unsupported feature: Code Modification on ""TA No. Absent Day 1"(Control 1113500006).OnValidate".

        //trigger  Absent Day 1"(Control 1113500006)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "TA No. Absent Day 1" <> '' then begin
          if GrTimeAcc.Get("TA No. Absent Day 1") then begin
            if GrTimeAcc."Class (Absent Days)" <> GrTimeAcc."Class (Absent Days)"::Application then begin
              Message(TgError006);
              "TA No. Absent Day 1" := '';
            end;
          end;
        end;
        if "TA No. Absent Day 1" <> '' then begin
          if "TA No. Absent Day 2" = '' then begin
            "TA No. Absent Day 2" := "TA No. Absent Day 1";
          end;
        end;

        CalcFields("TA Descr. Absent Day 1");
        CalcFields("TA Descr. Absent Day 2");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        "TA No. Absent Day 2" := "TA No. Absent Day 1";
        #14..16
        */
        //end;
        addfirst("Stand-In/Superiors 1/2")
        {
            group("HISAgiles Workflow Vertreter")
            {
                Caption = 'Agiles Workflow Vertreter';
                Visible = gbagiles;
                field("HISAgiles Substitute No."; "Agiles Substitute No.")
                {
                    Caption = 'Agiles Superior No.';
                    Visible = GbAgiles;

                    trigger OnValidate()
                    begin
                        CalcFields("Agiles Substitute Name");
                    end;
                }
                field("HISAgiles Substitute Name"; "Agiles Substitute Name")
                {
                    Caption = 'Agiles Superior Name';
                    Visible = GbAgiles;
                }
            }
        }
    }
    actions
    {
        modify("Absent Day / Time Account")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500055)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText052(Variable 1113500028)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText052 : DEU=Tarifurlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText052 : DEU=Urlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.

    var
        GrSetup3: Record "TempVision Setup Vol.3/T";

    var
        GrTimeAcc2: Record "Time Account/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError033: Label 'You have to enter a value!';
        TgError900: Label 'Wrong Entry!';

    var
        TgConstWORKFLOW: Label 'WORKFLOW';
        GbAgiles: Boolean;
        GrAgilesEmpl: Record "aWF - Employee";
        GfAgilesEmpl: Page "aWF - Employee List";
        GcAgilesSup: Code[20];
        GtAgilesSup: Text[80];


        //Unsupported feature: Code Modification on "OnInsertRecord".

        //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbTimeAccount then begin
          if ("TA No. Workflow" = '') and ("TA Value Workflow" = 0) then begin
            Error(TgError008);
        #4..16
           ("Superior No. 1" = '') and
           ("Superior No. 2" = '') and
           ("Superior No. 3" = '') and
           ("Superior No. 5" = '') and
           ("Superior No. 6" = '') then begin
          Error(TgError011);
        #23..26
        end;

        if GbTimeAccount then begin
          if "TA No. Workflow" <> '' then begin
            if GrTimeAcc.Get("TA No. Workflow") then begin
              if (GrTimeAcc."AT-Wf Create Remark mandatory") and (Comment = '') then begin
        #33..50
          end;
        end;

        LbFlag := false;
        LbFlag1 := false;
        if GrEmployee.Get("Employee No.") then begin
        #57..90
                GrTimePlan.SetRange(GrTimePlan."Current Date","From Date","To Date");
                if GrTimePlan.Find('-') then begin
                  repeat
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      LbFlag1 := true;
                    end;
                  until (GrTimePlan.Next = 0) or (LbFlag1);
                end;
        #99..138
                  if GrTimePlan.Find('-') then begin
                    repeat
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        LbFlag1 := true;
                      end;
                    until (GrTimePlan.Next = 0) or (LbFlag1);
                  end;
        #146..161
        end;

        if GoLicenseType = GoLicenseType::"Limited User" then begin
          if GbTimeAccount then begin
            GuSoftTermServices.ZeitkontoAntragSpeichern("Employee No.","From Date","To Date","TA No. Workflow","TA Value Workflow",
              Comment,GbError,GtError);
          end else begin
            GuSoftTermServices.AntragSpeichern("Employee No.","From Date","To Date","TA No. Absent Day 1","TA No. Absent Day 2",
              Comment,GbError,GtError);
          end;

          if GtError <> '' then begin
            if GbError then begin
              Error(GtError);
            end else begin
              Message(GtError);
            end;
          end;

          if GrSetup2."CC/ST LimitedUser w.Message" then begin
            Message(TgText100);
          end;
          exit(false);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19
           ("Superior No. 4" = '') and
        #20..29
          if "TA Value Workflow" = 0 then begin
            Error(TgError033);
          end;

        #30..53
        //DS01
        // START KVS001.stw
        // IF GbAgiles THEN BEGIN
        //  IF Rec."Agiles Substitute No." = '' THEN BEGIN
        //    ERROR(TgError900);
        //  END;
        // END;
        //DS01

        #54..93
                    if (GrTimePlan."TA No. Absent Day 1" <> '') then begin
                      if GrTimeAcc2.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if not GrTimeAcc2."AT-Wf w/o Abs. Verification"  then begin
                          LbFlag1 := true;
                        end;
                      end;
        #96..141
                        if GrTimeAcc2.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if not GrTimeAcc2."AT-Wf w/o Abs. Verification" then begin
                            LbFlag1 := true;
                          end;
                        end;
        #143..164
          if GrSetup2."GE/AT-Workflow Edit" = 0 then begin
            if GbTimeAccount then begin
              GuSoftTermServices.TimeAccApplicationSave("Employee No.","From Date","To Date","TA No. Workflow","TA Value Workflow",
                Comment,GbError,GtError);
            end else begin
              GuSoftTermServices.VacApplicationSave("Employee No.","From Date","To Date","TA No. Absent Day 1","TA No. Absent Day 2",
                Comment,GbError,GtError);
            end;
          end else begin
            if GbTimeAccount then begin
              GuSoftTermServices.TimeAccApplicationSaveEdit("Employee No.","From Date","To Date","TA No. Workflow","TA Value Workflow",
                Comment,"Stand-In No. 1","Stand-In No. 2","Stand-In No. 3","Stand-In No. 4","Stand-In No. 5","Stand-In No. 6",
                "Superior No. 1","Superior No. 2","Superior No. 3","Superior No. 4","Superior No. 5","Superior No. 6",GbError,GtError);
            end else begin
              GuSoftTermServices.VacApplicationSaveEdit("Employee No.","From Date","To Date","TA No. Absent Day 1","TA No. Absent Day 2",
                Comment,"Stand-In No. 1","Stand-In No. 2","Stand-In No. 3","Stand-In No. 4","Stand-In No. 5","Stand-In No. 6",
                "Superior No. 1","Superior No. 2","Superior No. 3","Superior No. 4","Superior No. 5","Superior No. 6",GbError,GtError);
        #178..180
        #173..185
        */
        //end;


        //Unsupported feature: Code Modification on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields(Name);

        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.","Employee No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'WORKFLOW');
        if GrEmplFieldLine.Find('-') then begin
          if GrEmplFieldLine."Stand-In No. 1" <> '' then begin
            if GrEmployee.Get(GrEmplFieldLine."Stand-In No. 1") then begin
        #9..268
            CalcFields("TA Desc. Workflow");
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstWORKFLOW);
        #6..271
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');

        #4..121
            end;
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

        #1..124

        //DS01
        GrSetup3.Get('1');
        GbAgiles := GrSetup3."GE/Agiles Superior";
        //DS01
        */
        //end;


        //Unsupported feature: Code Modification on "LookupEmployee(PROCEDURE 1113500000)".

        //procedure LookupEmployee();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        RcEmplNo := PcEmplNo;

        LiCount := 0;
        GvEmployee.Reset;
        if GvEmployee.Find('-') then begin
          repeat
            GvEmployee.DeleteAll;
          until GvEmployee.Next = 0;
        end;
        GrEmployee1.Reset;
        GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
        #12..45
        end;

        exit(RcEmplNo);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
          GvEmployee.DeleteAll;
        #9..48
        */
        //end;
}

