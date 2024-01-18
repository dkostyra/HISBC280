pageextension 50473 HISpageextension50473 extends "Approve Absences Appl. List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Approve Absences Appl. List/T"(Page 5056702)".

    layout
    {
        modify("W/Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify(GtStatusApproval)
        {
            ApplicationArea = All;
        }
        modify(GbProcessed)
        {
            ApplicationArea = All;
        }
        modify("W/Employee No.")
        {
            ApplicationArea = All;
        }
        modify("W/Name")
        {
            ApplicationArea = All;
        }
        modify("W/From Date")
        {
            ApplicationArea = All;
        }
        modify("W/To Date")
        {
            ApplicationArea = All;
        }
        modify("W/Time Acc. No. - Miss. Day 1")
        {
            ApplicationArea = All;
        }
        modify("W/Time Acc. Des. - Miss. Day 1")
        {
            ApplicationArea = All;
        }
        modify("W/Time Acc. No. - Miss. Day 2")
        {
            ApplicationArea = All;
        }
        modify("W/Time Acc. Des. - Miss. Day 2")
        {
            ApplicationArea = All;
        }
        modify("W/TA No. Workflow")
        {
            ApplicationArea = All;
        }
        modify("W/TA Desc. Workflow")
        {
            ApplicationArea = All;
        }
        modify("W/TA Value Workflow")
        {
            ApplicationArea = All;
        }
        modify("W/Comment")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Date")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Time")
        {
            ApplicationArea = All;
        }
        modify("W/Entered by User No.")
        {
            ApplicationArea = All;
        }
        modify(MyMatrix)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (SubPageLink) on "MyMatrix(Control 1000000000)".

    }
    actions
    {
        modify(Details)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Approve with remark")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500007>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500008>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Open Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Approved Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500019>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Canceled Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000006)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfApplApprove(Variable 1113500004)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfApplApprove : 1113500004;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfApplApprove : 1000000020;
    //Variable type has not been exported.

    var
        TgError999: Label 'Modifying not allowed for this user';

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "From Date" = 20010101D then begin
          CurrPage.MyMatrix.PAGE.SetDateFilter(GrSetup."GE/Begin of Current Period");
        end else begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("From Date");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "From Date" = 20010101D then begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("W/Division No.",GrSetup."GE/Begin of Current Period");
        end else begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("W/Division No.","W/From Date");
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


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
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

        #4..35
        Reset;
        FilterGroup(4);
        SetRange("Employee No.",GrEmployee."No.");
        SetRange("Empl. Field No.",'WORKFLOWLINE');
        SetRange("W/Status Processing",true);
        SetRange("W/Status Appl. Management",1,4);
        FilterGroup(0);
        #43..49

        GbMatrixVisible := not GrSetup2."GE/AT-Workflow wo. Matrix";

        SetRange("W/Status Appl. Management",1);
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

        #1..38
        SetRange("Empl. Field No.",TgConstWORKFLOWLINE);
        #40..52
        GrUserLine.Reset;
        GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
        if not GrUserLine.Find('-') then begin
          if GrSetup2."GE/TV-Access only for TV-User" then begin
            GbMatrixVisible := false;
          end;
        end;

        SetRange("W/Status Appl. Management",1);
        */
        //end;


        //Unsupported feature: Code Modification on "WorkFlowLineNew(PROCEDURE 5)".

        //procedure WorkFlowLineNew();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GoLicenseType = GoLicenseType::"Full User" then begin
          if not Rec.IsEmpty then begin
            GrEmplFieldLine1.Reset;
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Employee No.",PcEmplNo);
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Empl. Field No.",'WORKFLOWLINE');
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."W/Employee No.",GrEmplFieldLine."W/Employee No.");
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."W/From Date",GrEmplFieldLine."W/From Date");
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."W/To Date",GrEmplFieldLine."W/To Date");
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."W/Process No.",GrEmplFieldLine."W/Process No.");
            if not GrEmplFieldLine1.Find('-') then begin
              LiLineNo := 10000;
              GrEmplFieldLine1.Reset;
              GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Employee No.",PcEmplNo);
              GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Empl. Field No.",'WORKFLOWLINE');
              if GrEmplFieldLine1.Find('+') then begin
                LiLineNo := GrEmplFieldLine1."Line No." + 10000;
              end;
              GrEmplFieldLine1.Init;
              GrEmplFieldLine1."Employee No." := PcEmplNo;
              GrEmplFieldLine1."Empl. Field No." := 'WORKFLOWLINE';
              GrEmplFieldLine1."Line No." := LiLineNo;
              GrEmplFieldLine1.Insert;
            end;
        #24..120
            GrEmplFieldLine1."W/Superior No. 6 optional" := GrEmplFieldLine."W/Superior No. 6 optional";
            GrEmplFieldLine1.Modify;

            GuExpServices.CreateEMail(GrEmplFieldLine."W/Employee No.",PcEmplNo,GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
              GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment",0,Format(GrEmplFieldLine."W/Process No."));
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Empl. Field No.",TgConstWORKFLOWLINE);
        #6..13
              GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Empl. Field No.",TgConstWORKFLOWLINE);
              if GrEmplFieldLine1.FindLast then begin
        #16..19
              GrEmplFieldLine1."Empl. Field No." := TgConstWORKFLOWLINE;
        #21..123
            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmplFieldLine."W/Employee No.",PcEmplNo,GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment",0,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmplFieldLine."W/Employee No.",PcEmplNo,GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment",0,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "ApproveApplication(PROCEDURE 1000000003)".

        //procedure ApproveApplication();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Rec.IsEmpty then begin
          if "W/Status Appl. Management" <> "W/Status Appl. Management"::Open then begin
            Error(TgError003);
        #4..118
                  CurrPage.Update;
                  GrEmplFieldLine.ApplicationHasBeenApprovedOrRejected(false);
                end else begin
                  GuSoftTermServices.AntragGenehmigen(GrEmplFieldLine."W/Process No.",
                                                      GrEmployee."No.",GtRemark,true,GbError,GtError);

                  if GtError <> '' then begin
        #126..141
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..121
                  GuSoftTermServices.VacApplicationApprove(GrEmplFieldLine."W/Process No.",
        #123..144
        */
        //end;


        //Unsupported feature: Code Modification on "RejectApplication(PROCEDURE 1000000006)".

        //procedure RejectApplication();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Rec.IsEmpty then begin
          if "W/Status Appl. Management" <> "W/Status Appl. Management"::Open then begin
            Error(TgError003);
        #4..118
                  CurrPage.Update;
                  GrEmplFieldLine.ApplicationHasBeenApprovedOrRejected(false);
                end else begin
                  GuSoftTermServices.AntragGenehmigen(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,false,GbError,GtError);

                  if GtError <> '' then begin
                    if GbError then begin
        #126..139
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..121
                  GuSoftTermServices.VacApplicationApprove(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,false,GbError,GtError);
        #123..142
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecordPageTrigger(PROCEDURE 1000000000)".

        //procedure OnModifyRecordPageTrigger();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrEmplFieldLine."W/Stand-In No. 1" = GrEmployee."No." then begin
          if (GrEmplFieldLine."W/Stand-In Confirmation y 1" = false) and
             (GrEmplFieldLine."W/Stand-In Confirmation n 1" = false) then begin
        #4..20
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #29..44
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #53..103
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #112..153
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #162..177
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #186..236
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #245..286
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #295..310
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #319..369
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #378..419
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #428..443
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #452..502
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #511..552
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #561..576
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #585..635
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #644..685
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Open;
                GrEmplFieldLine."W/Status Processing" := true;
              end else begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
              end;
              if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #694..709
                end;
              end;
            end else begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
            end;
          end else begin
            LbFlag := true;
        #718..768
                 (GrEmplFieldLine."W/Superior No. 6" = '') then begin
                GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
                GrEmplFieldLine."W/Status Processing" := false;
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                   GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                if not GrSetup2."GE/AT-Workflow Parallel Si/Su" then begin
                  if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #777..808
          if GrEmplFieldLine."W/Superior Confirmation n 1" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 1",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 2" <> '' then begin
        #817..860
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 1",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        #869..878
          if GrEmplFieldLine."W/Superior Confirmation n 2" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 2",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #887..930
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 2",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        #939..948
          if GrEmplFieldLine."W/Superior Confirmation n 3" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 3",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #957..1000
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 3",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        #1009..1018
          if GrEmplFieldLine."W/Superior Confirmation n 4" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 4",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #1027..1070
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 4",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        #1079..1088
          if GrEmplFieldLine."W/Superior Confirmation n 5" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 5",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #1097..1140
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 5",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        #1149..1158
          if GrEmplFieldLine."W/Superior Confirmation n 6" then begin
            GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Rejected;
            GrEmplFieldLine."W/Status Processing" := false;
            GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
               GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 6",2,Format(GrEmplFieldLine."W/Process No."));
          end else begin
            LbFlag := true;
            if GrEmplFieldLine."W/Superior No. 1" <> '' then begin
        #1167..1210
            if LbFlag then begin
              GrEmplFieldLine."W/Status Appl. Management" := GrEmplFieldLine."W/Status Appl. Management"::Approved;
              GrEmplFieldLine."W/Status Processing" := false;
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                 GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 6",1,Format(GrEmplFieldLine."W/Process No."));
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..23
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #26..47
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 1",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #50..106

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 1",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 1",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #109..156
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #159..180
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 2",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #183..239

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 2",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 2",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #242..289
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #292..313
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 3",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #316..372

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 3",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 3",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #375..422
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #425..446
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 4",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #449..505

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 4",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 4",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #508..555
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #558..579
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 5",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #582..638

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 5",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 5",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #641..688
                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
                end;
        #691..712
              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 6",2,Format(GrEmplFieldLine."W/Process No."));
              end;
        #715..771

                if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                  GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Stand-In 6",1,Format(GrEmplFieldLine."W/Process No."));
                end else begin
                  GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                    GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Stand-In 6",1,Format(GrEmplFieldLine."W/Process No."));
                end;
        #774..811

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 1",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 1",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #814..863

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 1",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 1",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #866..881

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 2",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 2",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #884..933

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 2",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 2",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #936..951

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 3",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 3",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #954..1003

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 3",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 3",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #1006..1021

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 4",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 4",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #1024..1073

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 4",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 4",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #1076..1091

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 5",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 5",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #1094..1143

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 5",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 5",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #1146..1161

            if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
              GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 6",2,Format(GrEmplFieldLine."W/Process No."));
            end else begin
              GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 6",2,Format(GrEmplFieldLine."W/Process No."));
            end;
        #1164..1213

              if GrEmplFieldLine."W/TA No. Workflow" = '' then begin
                GuExpServices.CreateEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1",GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2",GrEmplFieldLine."W/Comment on Superior 6",1,Format(GrEmplFieldLine."W/Process No."));
              end else begin
                GuExpServices.CreateTimeAccEMail(GrEmployee."No.",GrEmplFieldLine."W/Employee No.",GrEmplFieldLine."W/From Date",GrEmplFieldLine."W/To Date",
                  GrEmplFieldLine."W/TA No. Workflow",GrEmplFieldLine."W/TA Value Workflow",GrEmplFieldLine."W/Comment on Superior 6",1,Format(GrEmplFieldLine."W/Process No."));
              end;
        #1216..1218
        */
        //end;
}

