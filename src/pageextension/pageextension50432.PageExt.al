pageextension 50432 HISpageextension50432 extends "Period Evaluate/T"
{
    // DS01 03.08.2018 Aufruf zum Füllen Lohnjournal Hörmann (Tabelle 50202)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS006  2018-07-24  stw     153          Extend Job Status with Lost
    // 002         2020-10-29  stw     1387         Move Code from CheckEmplNum to Codeunit
    // 
    // ---------------------------------------------------------------
    // VK01 31.01.2019 Erstellung Lohnschnittstelle zu Datev //FillIndivHÖRMDatevLohn

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Period Evaluate/T"(Page 5056401)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Period Evaluate/T"(Page 5056401)".

    layout
    {
        modify("1BTN")
        {
            ApplicationArea = All;
        }
        modify(GtName)
        {
            ApplicationArea = All;
        }
        modify(GdFrDat)
        {
            ApplicationArea = All;
        }
        modify(GdToDat)
        {
            ApplicationArea = All;
        }
        modify(GdToDatFDC)
        {
            ApplicationArea = All;
        }
        modify(GtFilterPayGroup)
        {
            ApplicationArea = All;
        }
        modify(GiProc)
        {
            ApplicationArea = All;
        }
        modify(GtDestCompany)
        {
            ApplicationArea = All;
        }
        modify(GcDestJournalName)
        {
            ApplicationArea = All;
        }
        modify(GtFilterTestEmpl)
        {
            ApplicationArea = All;
        }
        modify(GbTestintegration)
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
        modify(GcFilterTAGroup)
        {
            ApplicationArea = All;
        }
        modify(GbCASEDea)
        {
            ApplicationArea = All;
        }
        modify(GbPerDatPlus1Dea)
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Process No.")
        {
            ApplicationArea = All;
        }
        modify("From Period Date")
        {
            ApplicationArea = All;
        }
        modify("To Period Date")
        {
            ApplicationArea = All;
        }
        modify("Time Account No.")
        {
            ApplicationArea = All;
        }
        modify("Time Account Descr.")
        {
            ApplicationArea = All;
        }
        modify("Pay Type")
        {
            ApplicationArea = All;
        }
        modify("TA No. Value Car. Fwd.")
        {
            ApplicationArea = All;
        }
        modify("TA No. Added Value")
        {
            ApplicationArea = All;
        }
        modify("Time Account Value")
        {
            ApplicationArea = All;
        }
        modify("Payroll Value")
        {
            ApplicationArea = All;
        }
        modify("Time Account Formatting")
        {
            ApplicationArea = All;
        }
        modify("Integration Type")
        {
            ApplicationArea = All;
        }
        modify("Department No.")
        {
            ApplicationArea = All;
        }
        modify("Order No.")
        {
            ApplicationArea = All;
        }
        modify("Task No.")
        {
            ApplicationArea = All;
        }
        modify("Dimension 1")
        {
            ApplicationArea = All;
        }
        modify("Dimension 2")
        {
            ApplicationArea = All;
        }
        modify("Dimension 3")
        {
            ApplicationArea = All;
        }
        modify("Dimension 4")
        {
            ApplicationArea = All;
        }
        modify(Company)
        {
            ApplicationArea = All;
        }
        modify(Name)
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
        modify("Integrated Pay")
        {
            ApplicationArea = All;
        }
        modify("Integrated FDC")
        {
            ApplicationArea = All;
        }
        modify("Cancel Status FDC")
        {
            ApplicationArea = All;
        }
        modify(Processed)
        {
            ApplicationArea = All;
        }


        //Unsupported feature: Code Modification on "1BTN(Control 1113500007).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbWork := false;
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
        #12..74
          end;
        end;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
            GvEmployee.DeleteAll;
        #9..77
        */
        //end;


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 72).OnLookup".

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
        modify("<Action48>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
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
        modify("<Action100065>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action100062>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("BDE-Int")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Summary of payroll data")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Fill Payroll Journal/ Build Value Car. Fwd.")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("F&ill Absence Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Fi&ll Absence Journal NAPA")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Only Fill Payroll Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Create Values Car. Fwd. only")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Only Fill Payroll Corr. Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Absence Corr. Journal Filled")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&End of Period")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("A&nalysis FDC Data Projects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Ana&lysis FDC Data Details Projects")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Anal&ysis FDC Data Sums Orders")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Analys&is FDC Data Details Orders")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("S&ummary of FDC Data")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Check FDC Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Fill FDC Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Su&m of Payroll Data individual")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Pe&rcentual Bonus Processing per Department")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Percen&t Department Processing")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Percent &Order Processing")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Bonus Calculation (MAUL)")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Transfer of non-&dedicated Absent Times")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Delete process no. completely")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Reset Inte&gration Status")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000000>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(PI&KA) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(UNI) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(FINK) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(GM&W) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(MB) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(MB) Clocking Data E&xport")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(LAP) Datev Payroll")
        {

            //Unsupported feature: Property Modification (Name) on ""(LAP) Datev Payroll"(Action 166)".

            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(ANA) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(Uel&zen) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(GUT) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(IRLE) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(WEI) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(VIETZ) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(SKY) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(BARTSC&H) Datev Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Loga Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(GUS) Loga Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(HIM) Loga Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(HADR) S+P Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(FVM) S+P Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(KLUG) S+P Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&EMS) Export Clocking Data with TEs")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(E&MS) Export Clocking Data w/o TEs")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&FIS) Taylorix Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&KRU) Flex Entries")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&HEI) Soft-Research Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&THY) Bonus Preparation")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&LSF) Sinfonia Payrole")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&HVD) Time Entries")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&KEMP) Fixlohn")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(K&EMP) Bonus Import")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&INS) BRZ-Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&NIET) SAGE Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("(&OPEL) HANSALOG Payroll")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action152>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action151>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Create Added Values automatically")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Period End w/o Vac. Value Car. Fwd.")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action31>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""Delete process no. completely"(Action 26).OnAction".

        //trigger  completely"(Action 26)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GiProc = 0 then begin
          Error(TgError001);
        end;
        if Confirm(TgText014,false) then begin
          GrPeriodEntry.Reset;
          GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
          if GrPeriodEntry.Find('-') then begin
            repeat
              GrPeriodEntry.DeleteAll;
            until GrPeriodEntry.Next = 0;
          end;
        end;
        Message(TgText016);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
            GrPeriodEntry.DeleteAll;
        #11..13
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1000000000>"(Action 1000000000).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GtFilterTestEmpl = '' then begin
          Error(TgError006);
        end;
        #4..8

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GvCASE.Reset;
        #18..43
        end else begin
          Message(TgText074);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
          GrVarRec.DeleteAll;
        #15..46
        */
        //end;


        //Unsupported feature: Code Modification on ""&Create Added Values automatically"(Action 101).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText069,false) then begin
          FillPayData(true);
          GrRemarkLine.Reset;
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          GrRemarkLine.SetRange(GrRemarkLine."No.",Format(GiProc));
        #6..33
            FillAddedValue;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Confirm(TgText069,false) then begin
          if GrSetup2."PE/Sum Payroll no Filter Init" then begin
            FillPayData(false);
          end else begin
            FillPayData(true);
          end;
        #3..36
        */
        //end;
        addafter("&Summary of payroll data")
        {
            action("(LAP) Datev Payroll")
            {
                Caption = '(LAP) Datev Payroll';
                Image = ReceivablesPayables;

                trigger OnAction()
                begin
                    if GiProc = 0 then begin
                        Error(TgError001);
                    end else begin
                        GrRemarkLine.Reset;
                        GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
                        GrRemarkLine.SetRange(GrRemarkLine."No.", Format(GiProc));
                        if GrRemarkLine.Find('-') then begin
                            if GrRemarkLine."Function Code" <> TgField010 then begin
                                Error(TgError004);
                            end;
                        end else begin
                            Error(TgError003);
                        end;
                    end;

                    if Confirm(TgText027, false) then begin
                        FillIndivHÖRMDatevLohn;
                    end;
                end;
            }
        }
        moveafter("F&unctions"; "<Action125>")
        moveafter("<Action124>"; "<Action100062>")
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500112)".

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
        GaCR: Char;
        GaLF: Char;
        GrSetup3: Record "TempVision Setup Vol.3/T";
        GuSAPAbsence: Codeunit "SAP Absence/T";


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056401');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..10
          GdToDatFDC := GrSetup."GE/End of Current Period";
        end;

        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No.";
          Rec.SetRange(Rec."Process No.",GiProc);
        end;
        #21..47
          Rec."TA No. Added Value" := '';
          Rec.Insert;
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
        #2..13
        GaCR := 10;
        GaLF := 13;

        #14..16
        if GrRemarkLine.FindLast then begin
        #18..50
        */
        //end;


        //Unsupported feature: Code Modification on "CheckEmplNum(PROCEDURE 79)".

        //procedure CheckEmplNum();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CheckEmplNum

        if GrSetup2."XU/Parameter SYSTEM 12-40" then begin
          LiLimit := 40;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-50" then begin
          LiLimit := 50;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-80" then begin
          LiLimit := 80;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-120" then begin
          LiLimit := 120;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-150" then begin
          LiLimit := 150;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-250" then begin
          LiLimit := 250;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-300" then begin
          LiLimit := 300;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-500" then begin
          LiLimit := 500;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-750" then begin
          LiLimit := 750;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-850" then begin
          LiLimit := 850;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-1200" then begin
          LiLimit := 1200;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-1500" then begin
          LiLimit := 1500;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-2000" then begin
          LiLimit := 2000;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-3000" then begin
          LiLimit := 3000;
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-5000" then begin
          LiLimit := 5000;
        end;
        if GrSetup2."XU/Parameter SYSTEM variable" > 0 then begin
          LiLimit := GrSetup2."XU/Parameter SYSTEM variable";
        end;

        GvEmployee.Reset;
        if GvEmployee.Find('-') then begin
          repeat
            GvEmployee.DeleteAll;
          until GvEmployee.Next = 0;
        end;

        LiNumTotal := 0;
        GrCompany.Reset;
        if GrCompany.Find('-') then begin
          repeat
            GrEmployee2.ChangeCompany(GrCompany.Name);
            GrEmployee2.Reset;
            GrEmployee2.SetRange(GrEmployee2."All Modules Inactive",false);
            GrEmployee2.SetRange(GrEmployee2."Time Processing Inactive",false);
            if GrEmployee2.Find('-') then begin
              repeat
                LbNot := false;
                if (GrEmployee2."Employment Date" <> 0D) and
                   (GrEmployee2."Employment Date" > GrSetup."GE/End of Current Period") then begin
                  LbNot := true;
                end;
                if (GrEmployee2."Leaving Date" <> 0D) and
                   (GrEmployee2."Leaving Date" < GrSetup."GE/Begin of Current Period") then begin
                  LbNot := true;
                end;
                if not LbNot then begin
                  if not GvEmployee.Get(GrEmployee2."No.") then begin
                    GvEmployee.Init;
                    GvEmployee."No." := GrEmployee2."No.";
                    GvEmployee.Insert;
                    GvEmployee."ID No." := GrEmployee2."ID No.";
                    GvEmployee.Name := GrEmployee2.Name;
                    GvEmployee.Modify;
                    LiNumTotal := LiNumTotal + 1;
                  end else begin
                    GvEmployee.Reset;
                    GvEmployee.SetRange(GvEmployee."No.",GrEmployee2."No.");
                    GvEmployee.SetRange(GvEmployee."ID No.",GrEmployee2."ID No.");
                    GvEmployee.SetRange(GvEmployee.Name,GrEmployee2.Name);
                    if not GvEmployee.Find('-') then begin
                      LiNumTotal := LiNumTotal + 1;
                    end;
                  end;
                end;
              until GrEmployee2.Next = 0;
            end;
          until GrCompany.Next = 0;
        end;
        GrEmployee2.ChangeCompany(CompanyName);

        if (LiLimit > 0) and (LiNumTotal > LiLimit) then begin
          Error(TgText024,LiNumTotal);
        end;
        if GrSetup2."XU/Parameter SYSTEM 12-Date" <> 0D then begin
          if GrSetup."GE/Begin of Current Period" > GrSetup2."XU/Parameter SYSTEM 12-Date" then begin
            Error(TgText025,GrSetup2."XU/Parameter SYSTEM 12-Date");
          end;
        end;
        exit(true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //CheckEmplNum

        // START KVS002.stw
        exit(GuSAPAbsence.CheckEmplNum(GvEmployee,GrEmployee2,GrSetup,GrSetup2,GrCompany));
        // STOP KVS002.stw

        {
        IF GrSetup2."XU/Parameter SYSTEM 12-40" THEN BEGIN
          LiLimit := 40;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-50" THEN BEGIN
          LiLimit := 50;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-80" THEN BEGIN
          LiLimit := 80;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-120" THEN BEGIN
          LiLimit := 120;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-150" THEN BEGIN
          LiLimit := 150;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-250" THEN BEGIN
          LiLimit := 250;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-300" THEN BEGIN
          LiLimit := 300;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-500" THEN BEGIN
          LiLimit := 500;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-750" THEN BEGIN
          LiLimit := 750;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-850" THEN BEGIN
          LiLimit := 850;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-1200" THEN BEGIN
          LiLimit := 1200;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-1500" THEN BEGIN
          LiLimit := 1500;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-2000" THEN BEGIN
          LiLimit := 2000;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-3000" THEN BEGIN
          LiLimit := 3000;
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-5000" THEN BEGIN
          LiLimit := 5000;
        END;
        IF GrSetup2."XU/Parameter SYSTEM variable" > 0 THEN BEGIN
          LiLimit := GrSetup2."XU/Parameter SYSTEM variable";
        END;

        GvEmployee.RESET;
        IF GvEmployee.FIND('-') THEN BEGIN
          GvEmployee.DELETEALL;
        END;

        LiNumTotal := 0;
        GrCompany.RESET;
        IF GrCompany.FIND('-') THEN BEGIN
          REPEAT
            GrEmployee2.CHANGECOMPANY(GrCompany.Name);
            GrEmployee2.RESET;
            GrEmployee2.SETRANGE(GrEmployee2."All Modules Inactive",FALSE);
            GrEmployee2.SETRANGE(GrEmployee2."Time Processing Inactive",FALSE);
            IF GrEmployee2.FIND('-') THEN BEGIN
              REPEAT
                LbNot := FALSE;
                IF (GrEmployee2."Employment Date" <> 0D) AND
                   (GrEmployee2."Employment Date" > GrSetup."GE/End of Current Period") THEN BEGIN
                  LbNot := TRUE;
                END;
                IF (GrEmployee2."Leaving Date" <> 0D) AND
                   (GrEmployee2."Leaving Date" < GrSetup."GE/Begin of Current Period") THEN BEGIN
                  LbNot := TRUE;
                END;
                IF NOT LbNot THEN BEGIN
                  IF NOT GvEmployee.GET(GrEmployee2."No.") THEN BEGIN
                    GvEmployee.INIT;
                    GvEmployee."No." := GrEmployee2."No.";
                    GvEmployee.INSERT;
                    GvEmployee."ID No." := GrEmployee2."ID No.";
                    GvEmployee.Name := GrEmployee2.Name;
                    GvEmployee.MODIFY;
                    LiNumTotal := LiNumTotal + 1;
                  END ELSE BEGIN
                    GvEmployee.RESET;
                    GvEmployee.SETRANGE(GvEmployee."No.",GrEmployee2."No.");
                    GvEmployee.SETRANGE(GvEmployee."ID No.",GrEmployee2."ID No.");
                    GvEmployee.SETRANGE(GvEmployee.Name,GrEmployee2.Name);
                    IF NOT GvEmployee.FIND('-') THEN BEGIN
                      LiNumTotal := LiNumTotal + 1;
                    END;
                  END;
                END;
              UNTIL GrEmployee2.NEXT = 0;
            END;
          UNTIL GrCompany.NEXT = 0;
        END;
        GrEmployee2.CHANGECOMPANY(COMPANYNAME);

        IF (LiLimit > 0) AND (LiNumTotal > LiLimit) THEN BEGIN
          ERROR(TgText024,LiNumTotal);
        END;
        IF GrSetup2."XU/Parameter SYSTEM 12-Date" <> 0D THEN BEGIN
          IF GrSetup."GE/Begin of Current Period" > GrSetup2."XU/Parameter SYSTEM 12-Date" THEN BEGIN
            ERROR(TgText025,GrSetup2."XU/Parameter SYSTEM 12-Date");
          END;
        END;
        EXIT(TRUE);
        }
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayData(PROCEDURE 1)".

        //procedure FillPayData();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayData

        GwWindowMain.Open(TgField001 + TgField002);

        LbNotice := false;
        LbRejection := false;
        if (GrSetup2."PE/Check Deviations" = GrSetup2."PE/Check Deviations"::"Check with Message") or
           (GrSetup2."PE/Check Deviations" = GrSetup2."PE/Check Deviations"::"Check with Rejection") then begin
          GrEmployee.Reset;
          UserFilter;
          GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
          GrEmployee.SetRange(GrEmployee."Time Processing Inactive",false);
          if GtFilterPayGroup <> '' then
            GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
          if GtFilterTestEmpl <> '' then
            GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
          GlobalFilter;

          if GrEmployee.Find('-') then begin
            repeat
              LbLoop := false;
              if GrEmployee."No." = 'SYSTEM_SP' then begin
                LbLoop := true;
              end;
              if GrSetup."PE/Payroll Grp. Summary" then begin
                if GtFilterPayGroup = '' then begin
                  if GrEmployee."Pay Group No." <> '' then begin
                    LbLoop := true;
                  end;
                end;
              end;
              if not LbLoop then begin
                GwWindowMain.Update(1,GrEmployee."No.");
                GwWindowMain.Update(2,GrEmployee.Name);
                GrTimePlan.Reset;
                GrTimePlan.SetRange(GrTimePlan."Employee No.",GrEmployee."No.");
                GrTimePlan.SetRange(GrTimePlan."Current Date",GdFrDat,GdToDat);
                if GrTimePlan.Find('-') then begin
                  repeat
                    LbLoop := false;
                    LbFlag := false;
                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimePlan."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimePlan."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."Begin Integration" <> 0D) and
                       (GrEmployee."Begin Integration" > GrTimePlan."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimePlan."Current Date") then begin
                      LbLoop := true;
                    end;
                    if not LbLoop then begin
                      if (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Unfinished) or
                         (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Deviating) then begin
                        if GrSetup2."PE/Check Deviations" =
                           GrSetup2."PE/Check Deviations"::"Check with Message" then begin
                          LbNotice := true;
                        end;
                        if GrSetup2."PE/Check Deviations" =
                           GrSetup2."PE/Check Deviations"::"Check with Rejection" then begin
                          LbRejection := true;
                        end;
                      end;
                    end;
                  until GrTimePlan.Next = 0;
                end;
              end;
            until GrEmployee.Next = 0;
          end;
          if LbNotice then begin
            if not Confirm(TgText036,false) then begin
              GwWindowMain.Close();
              exit;
            end;
          end;
          if LbRejection then begin
            Message(TgText037);
            GwWindowMain.Close();
            exit;
          end;
        end;

        GvTimeAcc.Reset;
        if GvTimeAcc.Find('-') then begin
          repeat
            GvTimeAcc.DeleteAll;
          until GvTimeAcc.Next = 0;
        end;
        GrTimeAcc.Reset;
        if GrTimeAcc.Find('-') then begin
          repeat
            GvTimeAcc.Copy(GrTimeAcc);
            GvTimeAcc.Insert;
          until GrTimeAcc.Next = 0;
        end;

        if not GbTestintegration then begin
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
        end else begin
          GiProc := 999999;
          GrPeriodEntry.Reset;
          GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
          if GrPeriodEntry.Find('-') then begin
            repeat
              GrPeriodEntry.DeleteAll;
            until GrPeriodEntry.Next = 0;
          end;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            LbLoop := false;
            if GrEmployee."No." = 'SYSTEM_SP' then begin
              LbLoop := true;
            end;
            if GrSetup."PE/Payroll Grp. Summary" then begin
              if GtFilterPayGroup = '' then begin
                if GrEmployee."Pay Group No." <> '' then begin
                  LbLoop := true;
                end;
              end;
            end;
            if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GdToDat) then begin
              LbLoop := true;
            end;
            if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GdFrDat) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);
              GvTimeAcc.Reset;
              if GvTimeAcc.Find('-') then begin
                repeat
                  GvTimeAcc.Value := 0;
                  GvTimeAcc.Protected := false;
                  GvTimeAcc.Modify;
                until GvTimeAcc.Next = 0;
              end;
              for LiI := 1 to 10000 do begin
                LdmDate[LiI] := 0D;
              end;
              GrTimeEntry.Reset;
              GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
              GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat,GdToDat);
              if GrTimeEntry.Find('-') then begin
                repeat
                  LbLoop := false;
                  LbFlag := false;
                  if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."Begin Integration" <> 0D) and (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if GrSetup2."PE/Sum Filter already  integr." then begin
                    if GrTimePlan.Get(GrTimeEntry."Employee No.",GrTimeEntry."Current Date") then begin
                      if (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay") or
                         (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay/FDC") then begin
                        LbLoop := true;
                      end;
                    end;
                  end;
                  if not LbLoop then begin
                    LbFlag1 := true;
                    if GcFilterTAGroup <> '' then begin
                      LbFlag1 := false;
                      GrTAGrLine.Reset;
                      GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                      if GrTAGrLine.Find('-') then begin
                        repeat
                          if GrTAGrLine."Time Account No." <> '' then begin
                            if (GrTAGrLine."Time Account No." = GrTimeEntry."Time Account No.") then begin
                              LbFlag1 := true;
                            end;
                          end;
                        until (LbFlag1 = true) or (GrTAGrLine.Next = 0);
                      end;
                    end;
                    if LbFlag1 then begin
                      if GrTimeEntry."Time Account No." <> '' then begin
                        if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                           (GrTimeAcc."Pay Sum Inactive" = false) then begin
                          if (GrTimeAcc."Pay Type 1" <> '') or (GrTimeAcc."Pay Type 2" <> '') or
                             (GrTimeAcc."TA No. Value Car. Fwd." <> '') or (GrTimeAcc."TA No. Added Value" <> '') then begin
                            if not FillPayTimeType(GrTimeEntry."Department No.",
                              GrTimeEntry."Order No.",GrTimeEntry."Task No.",GrTimeEntry."Dimension 1",
                              GrTimeEntry."Dimension 2",GrTimeEntry."Dimension 3",GrTimeEntry."Dimension 4") then begin
                              if ((GrEmployee."Payroll/Absent Int. Inactive" = false) and
                                 (GrEmployee."Payroll Integration Inactive" = false)) or
                                 (GrEmployee."Summary of payroll data active" = true) then begin
                                if GrTimeAcc."Pay Type 1" <> '' then begin
                                  FillPayPeriodEntry(GrTimeAcc."Pay Type 1",'','');
                                  LbFlag := true;
                                end;
                                if GrTimeAcc."Pay Type 2" <> '' then begin
                                  FillPayPeriodEntry(GrTimeAcc."Pay Type 2",'','');
                                  LbFlag := true;
                                end;
                              end;
                              if not GrEmployee."Values Car. Fwd. Inactive" then begin
                                if GrTimeAcc."TA No. Value Car. Fwd." <> '' then begin
                                  FillPayPeriodEntry('',GrTimeAcc."TA No. Value Car. Fwd.",'');
                                  if not GrSetup2."PE/Cancel daily Payroll Int." then begin
                                    LbFlag := true;
                                  end;
                                end;
                              end;
                              if GrTimeAcc."TA No. Added Value" <> '' then begin
                                FillPayPeriodEntry('','',GrTimeAcc."TA No. Added Value");
                                if not GrSetup2."PE/Cancel daily Payroll Int." then begin
                                  LbFlag := true;
                                end;
                              end;
                            end else begin
                              LbFlag := true;
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                  if LbFlag then begin
                    if not GbTestintegration then begin
                      for LiI := 1 to 10000 do begin
                        if LdmDate[LiI] = 0D then begin
                          LdmDate[LiI] := GrTimeEntry."Current Date";
                          LiI := 10000;
                        end;
                      end;
                    end;
                  end;
                until GrTimeEntry.Next = 0;
              end;
              if not GbCASEDea then begin
                CaseInit;
                CaseProg1;
                CaseUpdatePeriodEntry;
              end;
              RoundDeptSplitting;
              for LiI := 1 to 10000 do begin
                if LdmDate[LiI] = 0D then begin
                  LiI := 10000;
                end else begin
                  if GrTimePlan.Get(GrEmployee."No.",LdmDate[LiI]) then begin
                    case GrTimePlan."TP/Integration Status" of
                      GrTimePlan."TP/Integration Status"::"Not Integrated":
                        begin
                          GrTimePlan."TP/Integration Status" := GrTimePlan."TP/Integration Status"::"Integrated Pay";
                          GrTimePlan.Modify;
                        end;
                      GrTimePlan."TP/Integration Status"::"Integrated FDC":
                        begin
                          GrTimePlan."TP/Integration Status" := GrTimePlan."TP/Integration Status"::"Integrated Pay/FDC";
                          GrTimePlan.Modify;
                        end;
                    end;
                  end;
                end;
              end;
            end;
            if GrSetup2."PE/Cancel daily Payroll Int." then begin
              for LiI := 1 to 10000 do begin
                LdmDate[LiI] := 0D;
              end;
              GrPeriodEntry1.Reset;
              GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
              GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::Pay);
              GrPeriodEntry1.SetRange(
                GrPeriodEntry1."Cancel Status Pay",GrPeriodEntry1."Cancel Status Pay"::"Cancel Buffer Pay");
              if GrPeriodEntry1.Find('-') then begin
                repeat
                  LbFlag := false;
                  for LiI := 1 to 10000 do begin
                    if LdmDate[LiI] = GrPeriodEntry1."From Period Date" then begin
                      LiI := 10000;
                      LbFlag := true;
                    end;
                  end;
                  if not LbFlag then begin
                    for LiI := 1 to 10000 do begin
                      if LdmDate[LiI] = 0D then begin
                        LdmDate[LiI] := GrPeriodEntry1."From Period Date";
                        LiI := 10000;
                      end;
                    end;
                  end;
                until GrPeriodEntry1.Next = 0;
              end;
              for LiI := 1 to 10000 do begin
                if LdmDate[LiI] <> 0D then begin
                  GrPeriodEntry1.Reset;
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."From Period Date",LdmDate[LiI]);
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::Pay);
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Cancel Status Pay",1,2);
                  if GrPeriodEntry1.Find('-') then begin
                    repeat
                      GrPeriodEntry2.Reset;
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Employee No.",GrEmployee."No.");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Process No.",GiProc);
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."From Period Date",GrPeriodEntry1."From Period Date");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Time Account No.",GrPeriodEntry1."Time Account No.");
                      if GrPeriodEntry2.Find('-') then begin
                        GrPeriodEntry2."Time Account Value" := GrPeriodEntry2."Time Account Value" +
                          GrPeriodEntry1."Time Account Value" * (-1);
                        GrPeriodEntry2."Cancel Status Pay" := GrPeriodEntry2."Cancel Status Pay"::"Cancelled Pay";
                        GrPeriodEntry2.Modify;
                      end else begin
                        GrPeriodEntry2.Init;
                        GrPeriodEntry2."Employee No." := GrEmployee."No.";
                        GrPeriodEntry2."Process No." := GiProc;
                        GrPeriodEntry2."From Period Date" := GrPeriodEntry1."From Period Date";
                        GrPeriodEntry2."To Period Date" := GrPeriodEntry1."To Period Date";
                        GrPeriodEntry2."Department No." := GrPeriodEntry1."Department No.";
                        GrPeriodEntry2."Order No." := GrPeriodEntry1."Order No.";
                        GrPeriodEntry2."Task No." := GrPeriodEntry1."Task No.";
                        GrPeriodEntry2."Dimension 1" := GrPeriodEntry1."Dimension 1";
                        GrPeriodEntry2."Dimension 2" := GrPeriodEntry1."Dimension 2";
                        GrPeriodEntry2."Dimension 3" := GrPeriodEntry1."Dimension 3";
                        GrPeriodEntry2."Dimension 4" := GrPeriodEntry1."Dimension 4";
                        GrPeriodEntry2."Time Account No." := GrPeriodEntry1."Time Account No.";
                        GrPeriodEntry2."Pay Type" := GrPeriodEntry1."Pay Type";
                        GrPeriodEntry2."TA No. Value Car. Fwd." := GrPeriodEntry1."TA No. Value Car. Fwd.";
                        GrPeriodEntry2."TA No. Added Value" := GrPeriodEntry1."TA No. Added Value";
                        GrPeriodEntry2.Insert;
                        GrPeriodEntry2."Time Account Value" := GrPeriodEntry1."Time Account Value" * (-1);
                        GrPeriodEntry2."Time Account Formatting" := GrPeriodEntry1."Time Account Formatting";
                        GrPeriodEntry2."Payroll Value" := GrPeriodEntry1."Payroll Value";
                        GrPeriodEntry2."Integration Type" := GrPeriodEntry1."Integration Type";
                        GrPeriodEntry2.Company := GrPeriodEntry1.Company;
                        GrPeriodEntry2."Entry Date" := Today;
                        GrPeriodEntry2."Entry Time" := Time;
                        GrPeriodEntry2."Created by User No." := UpperCase(UserId);
                        GrPeriodEntry2."Cancel Status Pay" := GrPeriodEntry2."Cancel Status Pay"::"Cancelled Pay";
                        GrPeriodEntry2.Modify;
                      end;
                      GrPeriodEntry1."Cancel Status Pay" := GrPeriodEntry1."Cancel Status Pay"::"Cancelled Pay";
                      GrPeriodEntry1.Modify;
                    until GrPeriodEntry1.Next = 0;
                  end;
                  GrTimeEntry.Reset;
                  GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                  GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdmDate[LiI]);
                  if GrTimeEntry.Find('-') then begin
                    repeat
                      LbLoop := false;
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Begin Integration" <> 0D) and
                         (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Payroll/Absent Int. Inactive" = true) or
                         (GrEmployee."Payroll Integration Inactive" = true) then begin
                        LbLoop := true;
                      end;
                      if not LbLoop then begin
                        if GrTimeEntry."Time Account No." <> '' then begin
                          if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                             (GrTimeAcc."Pay Type 1" <> '') and
                             (GrTimeAcc."Pay-Int. / Cancel inactive" = false) then begin
                            FillPayPeriodEntry(GrTimeAcc."Pay Type 1",'','');
                          end;
                        end;
                      end;
                    until GrTimeEntry.Next = 0;
                  end;
                end else begin
                  LiI := 10000;
                end;
              end;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField010;
          GrRemarkLine."Function Description" := TgField011;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProc;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        Commit;
        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then begin
          if GrEmployee.Get(GtFilterTestEmpl) then begin
            GcEmplNo := GtFilterTestEmpl;
            GtName := GrEmployee.Name;
          end;
          GrEmployee.Reset;
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);

          Rec.Reset;
          Rec.SetRange(Rec."Employee No.",GcEmplNo);
          Rec.SetRange(Rec."Process No.",GiProc);
          CurrPage.Update;
        end;
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Process Filter",GiProc);
        if PbGlobalFilterInit then begin
          GlobalFilterInit;
        end;
        Message(TgText009);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        #11..31
              if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
                LbLoop := true;
              end;
        #32..85
        #100..103
          if GrRemarkLine.FindLast then begin
        #105..113
            GrPeriodEntry.DeleteAll;
        #117..120
        #122..147
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
        #148..150

              GvTimeAcc.Reset;
              if GvTimeAcc.Find('-') then begin
                GvTimeAcc.DeleteAll;
              end;
              GrTimeAcc.Reset;
              if GrTimeAcc.Find('-') then begin
                repeat
                  GvTimeAcc.Copy(GrTimeAcc);
                  GvTimeAcc.Insert;
                until GrTimeAcc.Next = 0;
              end;

        #151..158

        #159..215
                                 (GrEmployee."Summary of payroll data Active" = true) then begin
        #217..446
        #448..467
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayTimeType(PROCEDURE 6)".

        //procedure FillPayTimeType();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayTimeType

        LbLoop := false;
        #4..61
                  if not LbLoop then begin
                    if GrTimeType."Then Pay Type" <> '' then begin
                      if ((GrEmployee."Payroll/Absent Int. Inactive" = false) and (GrEmployee."Payroll Integration Inactive" = false)) or
                         (GrEmployee."Summary of payroll data active" = true) then begin
                        FillPayPeriodEntry(GrTimeType."Then Pay Type",'','');
                      end;
                    end;
        #69..129
                  if not LbLoop then begin
                    if GrTimeType."Then Pay Type" <> '' then begin
                      if ((GrEmployee."Payroll/Absent Int. Inactive" = false) and (GrEmployee."Payroll Integration Inactive" = false)) or
                         (GrEmployee."Summary of payroll data active" = true) then begin
                        FillPayPeriodEntry(GrTimeType."Then Pay Type",'','');
                      end;
                    end;
        #137..146
          until GrTimeType.Next = 0;
        end;
        exit(LbReturn);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..64
                         (GrEmployee."Summary of payroll data Active" = true) then begin
        #66..132
                         (GrEmployee."Summary of payroll data Active" = true) then begin
        #134..149
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayTimeTypeWoAddingValue(PROCEDURE 1000000008)".

        //procedure FillPayTimeTypeWoAddingValue();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayTimeTypeWoAddingValue

        LbLoop := false;
        #4..61
                  if not LbLoop then begin
                    if GrTimeType."Then Pay Type" <> '' then begin
                      if ((GrEmployee."Payroll/Absent Int. Inactive" = false) and (GrEmployee."Payroll Integration Inactive" = false)) or
                         (GrEmployee."Summary of payroll data active" = true) then begin
                        FillPayPeriodEntryWoAddingVal(GrTimeType."Then Pay Type",'','');
                      end;
                    end;
        #69..129
                  if not LbLoop then begin
                    if GrTimeType."Then Pay Type" <> '' then begin
                      if ((GrEmployee."Payroll/Absent Int. Inactive" = false) and (GrEmployee."Payroll Integration Inactive" = false)) or
                         (GrEmployee."Summary of payroll data active" = true) then begin
                        FillPayPeriodEntryWoAddingVal(GrTimeType."Then Pay Type",'','');
                      end;
                    end;
        #137..146
          until GrTimeType.Next = 0;
        end;
        exit(LbReturn);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..64
                         (GrEmployee."Summary of payroll data Active" = true) then begin
        #66..132
                         (GrEmployee."Summary of payroll data Active" = true) then begin
        #134..149
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillPayJournal(PROCEDURE 2)".



        //Unsupported feature: Code Modification on "FillPayJournal(PROCEDURE 2)".

        //procedure FillPayJournal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayJournal

        if PbPayJournal then begin
          case GrSetup."GE/Customer Parameter" of
            'NEUMAN':
              begin
                if not GuExpServicesPayAbsFDC.PayJournal(GiProc) then begin
                  exit;
                end;
              end;
            'TEBA':
              begin
                if not GuExpServicesPayExtInt.PayJournalExt(GiProc,GtDestCompany,GcDestJournalName,
                   GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                   GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                  exit;
                end;
              end;
            'LEDERER':
              begin
                if not GuExpServicesPayAbsFDC.DatevJournalLED(GiProc) then begin
                  exit;
                end;
              end;
            'BAUMANN':
              begin
                if not GuExpServicesPayExtInt.PayJournalExtBAU(GiProc,GtDestCompany,GcDestJournalName,
                   GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                   GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                  exit;
                end;
              end;
            'PIAD':
              begin
                if not GuExpServicesPayAbsFDC.PayJournalExtPIAD(GiProc,GtDestCompany,GcDestJournalName,
                   GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                   GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                  exit;
                end;
              end;
            'PILZLAND':
              begin
                if not GuExpServicesPayExtInt.PayJournalExtPILZ(GiProc,GtDestCompany,GcDestJournalName,
                   GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                   GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                  exit;
                end;
              end;
            else
              case GrSetup."GE/Payroll Journal" of
                GrSetup."GE/Payroll Journal"::"Lessor Payroll":
                  begin
                    if GrSetup2."PE/Int. in Corr. Journal" then begin
                      GuExpServicesPayExtInt.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                      if not GuExpServicesPayExtInt.PayCorrJournalExt(GiProc,GtDestCompany,GcDestJournalName,
                         GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                         GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                        exit;
                      end;
                    end else begin
                      GuExpServicesPayExtInt.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                      if not GuExpServicesPayExtInt.PayJournalExt(GiProc,GtDestCompany,GcDestJournalName,
                         GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                         GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                        exit;
                      end;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::TempVision:
                  begin
                    GuExpServicesPayExtInt.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                    if not GuExpServicesPayExtInt.PayJournalInt(GiProc,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::"NAPA Sums/Absent Times":
                  begin
                    GuExpServicesPayAbsFDC.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                    if not GuExpServicesPayAbsFDC.PayJournalNAPA(GiProc,GdFrDat,GdToDat,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj,
                       GcFilterTAGroup) then begin
                      exit;
                    end;
                    if not GuExpServicesPayAbsFDC.AbsJournalNAPA(GiProc,GdFrDat,GdToDat,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj,
                       GcFilterTAGroup) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::"Payroll CH":
                  begin
                    if not GuExpServicesPayAbsFDC.PayJournalCH(GiProc,GdFrDat,GdToDat,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::"Payroll Poland":
                  begin
                    if not GuExpServicesPayAbsFDC.PayJournalPolen(GiProc,GdFrDat,GdToDat,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::"NAPA Sums/Missing Times separated":
                  begin
                    GuExpServicesPayAbsFDC.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                    if not GuExpServicesPayAbsFDC.PayJournalNAPA(GiProc,GdFrDat,GdToDat,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj,
                       GcFilterTAGroup) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::"Bauvision Payroll":
                  begin
                    if not GuExpServicesPayAbsFDC.PayJournalBAUVI(GiProc,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::Primevision:
                  begin
                    if not GuExpServicesPayAbsFDC.PayJournalPRIME(GiProc,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
                GrSetup."GE/Payroll Journal"::Omega:
                  begin
                    if not GuExpServicesPayAbsFDC.PayJournalOMEGA(GiProc,GtDestCompany,GcDestJournalName,
                       GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                       GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                      exit;
                    end;
                  end;
              end;
          end;
        end;

        if GbTestintegration then begin
          exit;
        end;

        if PbCarFwd then begin
          LbWork := true;
          if GrSetup."GE/Begin Production Run" <> 0D then begin
            if GrSetup."GE/Begin Production Run" > GdFrDat then begin
              LbWork := false;
              Message(TgError007,GrSetup."GE/Begin Production Run");
            end;
          end;
          if LbWork then begin
            GwWindowMain.Open(TgField001 + TgField002);

            GrEmployee.Reset;
            UserFilter;
            GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
            GrEmployee.SetRange(GrEmployee."Values Car. Fwd. Inactive",false);
            if GtFilterPayGroup <> '' then
              GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
            GlobalFilter;

            if GrEmployee.Find('-') then begin
              repeat
                GwWindowMain.Update(1,GrEmployee."No.");
                GwWindowMain.Update(2,GrEmployee.Name);

                GrTimeAcc.Reset;
                GrTimeAcc.SetFilter(GrTimeAcc."TA No. Value Car. Fwd.",'<>%1','');
                if GrTimeAcc.Find('-') then begin
                  repeat
                    GrTimeEntry.Reset;
                    GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                    GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdToDat + 1);
                    GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Value Car. Fwd.");
                    if GrTimeEntry.Find('-') then begin
                      repeat
                        GrTimeEntry.Delete;
                        if GrTimePlan.Get(GrEmployee."No.",GdToDat + 1) then begin
                          GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                          GrTimePlan.Modify;
                        end;
                      until GrTimeEntry.Next = 0;
                    end;
                  until GrTimeAcc.Next = 0;
                end;
                GrTimeAcc.Reset;
                GrTimeAcc.SetFilter(GrTimeAcc."TA No. Added Value",'<>%1','');
                if GrTimeAcc.Find('-') then begin
                  repeat
                    GrTimeEntry.Reset;
                    GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                    LdDate := GdFrDat;
                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                       (GrEmployee."Employment Date" <= GdToDat) then begin
                      LdDate := GrEmployee."Employment Date";
                    end;
                    GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                    GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Added Value");
                    if GrTimeEntry.Find('-') then begin
                      repeat
                        GrTimeEntry.DeleteAll;
                      until GrTimeEntry.Next = 0;
                    end;
                  until GrTimeAcc.Next = 0;
                end;

                GrPeriodEntry.Reset;
                GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
                GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
                if GrPeriodEntry.Find('-') then begin
                  repeat
                    if GrPeriodEntry."TA No. Value Car. Fwd." <> '' then begin
                      if GrTimeAcc.Get(GrPeriodEntry."TA No. Value Car. Fwd.") then begin
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GrPeriodEntry."To Period Date" + 1);
                        GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Value Car. Fwd.");
                        if not GrTimeEntry.Find('-') then begin
                          GrTimeEntry.Reset;
                          GrTimeEntry.Init;
                          GrTimeEntry."Employee No." := GrEmployee."No.";
                          GrTimeEntry."Current Date" := GrPeriodEntry."To Period Date" + 1;
                          GrTimeEntry."Department No." := GrEmployee."Department No.";
                          GrTimeEntry."Order No." := '';
                          GrTimeEntry."Task No." := '';
                          GrTimeEntry."Dimension 1" := '';
                          GrTimeEntry."Dimension 2" := '';
                          GrTimeEntry."Dimension 3" := '';
                          GrTimeEntry."Dimension 4" := '';
                          GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Value Car. Fwd.";
                          GrTimeEntry.Insert;
                        end;
                        GrTimeEntry."Time Account Value" := GrTimeEntry."Time Account Value" + GrPeriodEntry."Time Account Value";
                        GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                        GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                        GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                        GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                        GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                        GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                        GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                        GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                        GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                        GrTimeEntry."Record protected" := true;
                        GrTimeEntry.Modify;

                        if GrTimePlan.Get(GrTimeEntry."Employee No.",GrPeriodEntry."To Period Date" + 1) then begin
                          GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                          GrTimePlan.Modify;
                        end;
                      end;
                    end;
                    if GrPeriodEntry."TA No. Added Value" <> '' then begin
                      if GrTimeAcc.Get(GrPeriodEntry."TA No. Added Value") then begin
                        LdDate := GrPeriodEntry."From Period Date";
                        if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                           (GrEmployee."Employment Date" <= GrPeriodEntry."To Period Date") then begin
                          LdDate := GrEmployee."Employment Date";
                        end;
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                        GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Added Value");
                        if not GrTimeEntry.Find('-') then begin
                          GrTimeEntry.Reset;
                          GrTimeEntry.Init;
                          GrTimeEntry."Employee No." := GrEmployee."No.";
                          GrTimeEntry."Current Date" := LdDate;
                          GrTimeEntry."Department No." := GrEmployee."Department No.";
                          GrTimeEntry."Order No." := '';
                          GrTimeEntry."Task No." := '';
                          GrTimeEntry."Dimension 1" := '';
                          GrTimeEntry."Dimension 2" := '';
                          GrTimeEntry."Dimension 3" := '';
                          GrTimeEntry."Dimension 4" := '';
                          GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Added Value";
                          GrTimeEntry.Insert;
                        end;
                        GrTimeEntry."Time Account Value" := GrPeriodEntry."Time Account Value";
                        GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                        GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                        GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                        GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                        GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                        GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                        GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                        GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                        GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                        GrTimeEntry."Record protected" := true;
                        GrTimeEntry.Modify;
                      end;
                    end;
                  until GrPeriodEntry.Next = 0;
                end;

                if GrSetup2."PE/auto.Preproc. when Carried" then begin
                  LbFlag := false;
                  if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                    if (GrPayGroup."Begin current Period" <> 0D) and
                       (GrPayGroup."End current Period" <> 0D) then begin
                      LbFlag := true;
                      if (GrPeriodEntry."To Period Date" < GrPayGroup."Begin current Period") then begin
                        if not GuStdServices.AutoPreprocSumValuesForEmpl(GrEmployee."No.") then begin
                          GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                          GrPeriodEntry."To Period Date" + 1,true,true,true,true,true,false);
                        end else begin
                          if GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,1,false,false) < Today then begin
                            GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                            GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,1,false,false),true,true,true,true,true,false);
                          end else begin
                            GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                            Today - 1,true,true,true,true,true,false);
                          end;
                        end;
                        GuProcServices.CallRun;
                      end;
                    end;
                  end;
                  if not LbFlag then begin
                    if (GrPeriodEntry."To Period Date" < GrSetup."GE/Begin of Current Period") then begin
                      if not GuStdServices.AutoPreprocSumValuesForEmpl(GrEmployee."No.") then begin
                        GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                        GrPeriodEntry."To Period Date" + 1,true,true,true,true,true,false);
                      end else begin
                        if GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,0,false,true) < Today then begin
                          GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                          GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,0,false,true),true,true,true,true,true,false);
                        end else begin
                          GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                          Today - 1,true,true,true,true,true,false);
                        end;
                      end;
                      GuProcServices.CallRun;
                    end;
                  end;
                end;
              until GrEmployee.Next = 0;
            end;

            GwWindowMain.Close();
          end;
        end;

        GiProcOld := GiProc;
        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No." + 1;
        end else begin
          GiProc := 1;
        end;
        GrRemarkLine.Init;
        GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
        GrRemarkLine."No." := Format(GiProc);
        GrRemarkLine."Line No." := 10000;
        GrRemarkLine.Insert;
        GrRemarkLine."Process No." := GiProc;
        GrRemarkLine."Entry Date" := Today;
        GrRemarkLine."Entry Time" := Time;
        GrRemarkLine."Created by User No." := UpperCase(UserId);
        GrRemarkLine."From Period Date" := GdFrDat;
        GrRemarkLine."To Period Date" := GdToDat;
        GrRemarkLine."Function Code" := TgField012;
        if (PbPayJournal = true) and (PbCarFwd = true) then begin
          GrRemarkLine."Function Description" := TgField013;
        end else begin
          if (PbPayJournal = true) and (PbCarFwd = false) then begin
            GrRemarkLine."Function Description" := TgField014;
          end else begin
            if (PbPayJournal = false) and (PbCarFwd = true) then begin
              GrRemarkLine."Function Description" := TgField015;
            end else begin
              if (PbPayJournal = false) and (PbCarFwd = false) then begin
                GrRemarkLine."Function Description" := TgField016;
              end;
            end;
          end;
        end;
        GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
        if GtDestCompany <> '' then begin
          GrRemarkLine.Company := GtDestCompany;
        end else begin
          GrRemarkLine.Company := CompanyName;
        end;
        GrRemarkLine."Processed Process No." := GiProcOld;
        GrRemarkLine.FillPayJournal := PbPayJournal;
        GrRemarkLine.CreateValuesCarFwd := PbCarFwd;
        GrRemarkLine."Employee Filter" := GtFilterEmployee;
        GrRemarkLine."Department Filter" := GtFilterDepartment;
        GrRemarkLine."Division Filter" := GtFilterDivision;
        GrRemarkLine."Activity Filter" := GtFilterActivity;
        GrRemarkLine."Company Filter" := GtFilterComp;
        GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
        GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
        GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
        GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
        GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
        GrRemarkLine.Modify;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText011);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        //DS01
            'KUMAPROJ':
              begin
                GuExpServicesPayExtInt.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                if not GuExpServicesPayExtInt.PayJournalHÖR(GiProc,GtDestCompany,GcDestJournalName,
                    GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                    GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
        #8..10
        //DS01
        #5..163
        #165..172
                LbLoop := false;
                if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
                  LbLoop := true;
                end;
                if not LbLoop then begin
                  GwWindowMain.Update(1,GrEmployee."No.");
                  GwWindowMain.Update(2,GrEmployee.Name);

                  GrTimeAcc.Reset;
                  GrTimeAcc.SetFilter(GrTimeAcc."TA No. Value Car. Fwd.",'<>%1','');
                  if GrTimeAcc.Find('-') then begin
                    repeat
                      GrTimeEntry.Reset;
                      GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                      GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdToDat + 1);
                      GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Value Car. Fwd.");
                      if GrTimeEntry.Find('-') then begin
                        repeat
                          GrTimeEntry.Delete;
                          if GrTimePlan.Get(GrEmployee."No.",GdToDat + 1) then begin
                            GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                            GrTimePlan.Modify;
                          end;
                        until GrTimeEntry.Next = 0;
                      end;
                    until GrTimeAcc.Next = 0;
                  end;
                  GrTimeAcc.Reset;
                  GrTimeAcc.SetFilter(GrTimeAcc."TA No. Added Value",'<>%1','');
                  if GrTimeAcc.Find('-') then begin
                    repeat
                      GrTimeEntry.Reset;
                      GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                      LdDate := GdFrDat;
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                         (GrEmployee."Employment Date" <= GdToDat) then begin
                        LdDate := GrEmployee."Employment Date";
                      end;
                      GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                      GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Added Value");
                      if GrTimeEntry.Find('-') then begin
                        GrTimeEntry.DeleteAll;
                      end;
                    until GrTimeAcc.Next = 0;
                  end;

                  GrPeriodEntry.Reset;
                  GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
                  GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
                  if GrPeriodEntry.Find('-') then begin
                    repeat
                      if GrPeriodEntry."TA No. Value Car. Fwd." <> '' then begin
                        if GrTimeAcc.Get(GrPeriodEntry."TA No. Value Car. Fwd.") then begin
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GrPeriodEntry."To Period Date" + 1);
                          GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Value Car. Fwd.");
                          if not GrTimeEntry.Find('-') then begin
                            GrTimeEntry.Reset;
                            GrTimeEntry.Init;
                            GrTimeEntry."Employee No." := GrEmployee."No.";
                            GrTimeEntry."Current Date" := GrPeriodEntry."To Period Date" + 1;
                            GrTimeEntry."Department No." := GrEmployee."Department No.";
                            GrTimeEntry."Order No." := '';
                            GrTimeEntry."Task No." := '';
                            GrTimeEntry."Dimension 1" := '';
                            GrTimeEntry."Dimension 2" := '';
                            GrTimeEntry."Dimension 3" := '';
                            GrTimeEntry."Dimension 4" := '';
                            GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Value Car. Fwd.";
                            GrTimeEntry.Insert;
                          end;
                          GrTimeEntry."Time Account Value" := GrTimeEntry."Time Account Value" + GrPeriodEntry."Time Account Value";
                          GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                          GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                          GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                          GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                          GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                          GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                          GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                          GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                          GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                          GrTimeEntry."Record protected" := true;
                          GrTimeEntry.Modify;

                          if GrTimePlan.Get(GrTimeEntry."Employee No.",GrPeriodEntry."To Period Date" + 1) then begin
                            GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                            GrTimePlan.Modify;
                          end;
                        end;
                      end;
                      if GrPeriodEntry."TA No. Added Value" <> '' then begin
                        if GrTimeAcc.Get(GrPeriodEntry."TA No. Added Value") then begin
                          LdDate := GrPeriodEntry."From Period Date";
                          if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                             (GrEmployee."Employment Date" <= GrPeriodEntry."To Period Date") then begin
                            LdDate := GrEmployee."Employment Date";
                          end;
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                          GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Added Value");
                          if not GrTimeEntry.Find('-') then begin
                            GrTimeEntry.Reset;
                            GrTimeEntry.Init;
                            GrTimeEntry."Employee No." := GrEmployee."No.";
                            GrTimeEntry."Current Date" := LdDate;
                            GrTimeEntry."Department No." := GrEmployee."Department No.";
                            GrTimeEntry."Order No." := '';
                            GrTimeEntry."Task No." := '';
                            GrTimeEntry."Dimension 1" := '';
                            GrTimeEntry."Dimension 2" := '';
                            GrTimeEntry."Dimension 3" := '';
                            GrTimeEntry."Dimension 4" := '';
                            GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Added Value";
                            GrTimeEntry.Insert;
                          end;
                          GrTimeEntry."Time Account Value" := GrPeriodEntry."Time Account Value";
                          GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                          GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                          GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                          GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                          GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                          GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                          GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                          GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                          GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                          GrTimeEntry."Record protected" := true;
                          GrTimeEntry.Modify;
                        end;
                      end;
                    until GrPeriodEntry.Next = 0;
                  end;

                  if GrSetup2."PE/auto.Preproc. when Carried" then begin
                    LbFlag := false;
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LbFlag := true;
                        if (GrPeriodEntry."To Period Date" < GrPayGroup."Begin current Period") then begin
                          if not GuStdServices.AutoPreprocSumValuesForEmpl(GrEmployee."No.") then begin
                            GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                            GrPeriodEntry."To Period Date" + 1,true,true,true,true,true,false);
                          end else begin
                            if GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,1,false,false) < Today then begin
                              GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                              GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,1,false,false),true,true,true,true,true,false);
                            end else begin
                              GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                              Today - 1,true,true,true,true,true,false);
                            end;
                          end;
                          GuProcServices.CallRun;
        #259..261
                    if not LbFlag then begin
                      if (GrPeriodEntry."To Period Date" < GrSetup."GE/Begin of Current Period") then begin
        #313..316
                          if GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,0,false,true) < Today then begin
                            GuProcServices.ExternalProcessing(GrEmployee."No.",GrPeriodEntry."To Period Date" + 1,
                            GuStdServices.TvGoMonth(GrPeriodEntry."To Period Date" + 1,0,false,true),true,true,true,true,true,false);
        #320..328
        #346..357
        if GrRemarkLine.FindLast then begin
        #359..413
        #415..420
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillAddedValue(PROCEDURE 76)".



        //Unsupported feature: Code Modification on "FillAddedValue(PROCEDURE 76)".

        //procedure FillAddedValue();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillAddedValue

        if GbTestintegration then begin
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Values Car. Fwd. Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GrTimeAcc.Reset;
            GrTimeAcc.SetFilter(GrTimeAcc."TA No. Added Value",'<>%1','');
            if GrTimeAcc.Find('-') then begin
              repeat
                GrTimeEntry.Reset;
                GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                LdDate := GdFrDat;
                if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                   (GrEmployee."Employment Date" <= GdToDat) then begin
                  LdDate := GrEmployee."Employment Date";
                end;
                GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Added Value");
                if GrTimeEntry.Find('-') then begin
                  repeat
                    GrTimeEntry.DeleteAll;
                  until GrTimeEntry.Next = 0;
                end;
              until GrTimeAcc.Next = 0;
            end;

            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if GrPeriodEntry."TA No. Added Value" <> '' then begin
                  if GrTimeAcc.Get(GrPeriodEntry."TA No. Added Value") then begin
                    LdDate := GrPeriodEntry."From Period Date";
                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                       (GrEmployee."Employment Date" <= GrPeriodEntry."To Period Date") then begin
                      LdDate := GrEmployee."Employment Date";
                    end;
                    GrTimeEntry.Reset;
                    GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                    GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                    GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                    GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Added Value");
                    if not GrTimeEntry.Find('-') then begin
                      GrTimeEntry.Reset;
                      GrTimeEntry.Init;
                      GrTimeEntry."Employee No." := GrEmployee."No.";
                      GrTimeEntry."Current Date" := LdDate;
                      GrTimeEntry."Department No." := GrEmployee."Department No.";
                      GrTimeEntry."Order No." := '';
                      GrTimeEntry."Task No." := '';
                      GrTimeEntry."Dimension 1" := '';
                      GrTimeEntry."Dimension 2" := '';
                      GrTimeEntry."Dimension 3" := '';
                      GrTimeEntry."Dimension 4" := '';
                      GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Added Value";
                      GrTimeEntry.Insert;
                    end;
                    GrTimeEntry."Time Account Value" := GrPeriodEntry."Time Account Value";
                    GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                    GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                    GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                    GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                    GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                    GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                    GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                    GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                    GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                    GrTimeEntry."Record protected" := true;
                    GrTimeEntry.Modify;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        GwWindowMain.Close();

        GiProcOld := GiProc;
        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No." + 1;
        end else begin
          GiProc := 1;
        end;
        GrRemarkLine.Init;
        GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
        GrRemarkLine."No." := Format(GiProc);
        GrRemarkLine."Line No." := 10000;
        GrRemarkLine.Insert;
        GrRemarkLine."Process No." := GiProc;
        GrRemarkLine."Entry Date" := Today;
        GrRemarkLine."Entry Time" := Time;
        GrRemarkLine."Created by User No." := UpperCase(UserId);
        GrRemarkLine."From Period Date" := GdFrDat;
        GrRemarkLine."To Period Date" := GdToDat;
        GrRemarkLine."Function Code" := TgField012;
        GrRemarkLine."Function Description" := TgField053;
        GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
        if GtDestCompany <> '' then begin
          GrRemarkLine.Company := GtDestCompany;
        end else begin
          GrRemarkLine.Company := CompanyName;
        end;
        GrRemarkLine."Processed Process No." := GiProcOld;
        GrRemarkLine.AddedValuesAutomatically := true;
        GrRemarkLine."Employee Filter" := GtFilterEmployee;
        GrRemarkLine."Department Filter" := GtFilterDepartment;
        GrRemarkLine."Division Filter" := GtFilterDivision;
        GrRemarkLine."Activity Filter" := GtFilterActivity;
        GrRemarkLine."Company Filter" := GtFilterComp;
        GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
        GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
        GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
        GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
        GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
        GrRemarkLine.Modify;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText070);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        #11..18
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrTimeAcc.Reset;
              GrTimeAcc.SetFilter(GrTimeAcc."TA No. Added Value",'<>%1','');
              if GrTimeAcc.Find('-') then begin
                repeat
                  GrTimeEntry.Reset;
                  GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                  LdDate := GdFrDat;
                  if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                     (GrEmployee."Employment Date" <= GdToDat) then begin
                    LdDate := GrEmployee."Employment Date";
                  end;
                  GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                  GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Added Value");
                  if GrTimeEntry.Find('-') then begin
                    GrTimeEntry.DeleteAll;
                  end;
                until GrTimeAcc.Next = 0;
              end;

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if GrPeriodEntry."TA No. Added Value" <> '' then begin
                    if GrTimeAcc.Get(GrPeriodEntry."TA No. Added Value") then begin
                      LdDate := GrPeriodEntry."From Period Date";
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > LdDate) and
                         (GrEmployee."Employment Date" <= GrPeriodEntry."To Period Date") then begin
                        LdDate := GrEmployee."Employment Date";
                      end;
                      GrTimeEntry.Reset;
                      GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                      GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                      GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                      GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrPeriodEntry."TA No. Added Value");
                      if not GrTimeEntry.Find('-') then begin
                        GrTimeEntry.Reset;
                        GrTimeEntry.Init;
                        GrTimeEntry."Employee No." := GrEmployee."No.";
                        GrTimeEntry."Current Date" := LdDate;
                        GrTimeEntry."Department No." := GrEmployee."Department No.";
                        GrTimeEntry."Order No." := '';
                        GrTimeEntry."Task No." := '';
                        GrTimeEntry."Dimension 1" := '';
                        GrTimeEntry."Dimension 2" := '';
                        GrTimeEntry."Dimension 3" := '';
                        GrTimeEntry."Dimension 4" := '';
                        GrTimeEntry."Time Account No." := GrPeriodEntry."TA No. Added Value";
                        GrTimeEntry.Insert;
                      end;
                      GrTimeEntry."Time Account Value" := GrPeriodEntry."Time Account Value";
                      GrTimeEntry."TA Class (General)" := GrTimeAcc."Class (General)";
                      GrTimeEntry."TA Class (Statistics)" := GrTimeAcc."Class (Statistics)";
                      GrTimeEntry."TA Class (Absent Days)" := GrTimeAcc."Class (Absent Days)";
                      GrTimeEntry."TA Class (Time Processing)" := GrTimeAcc."Class (Time Processing)";
                      GrTimeEntry."TA Class (Individual)" := GrTimeAcc."Class (Individual)";
                      GrTimeEntry."TA Class (Employee Info)" := GrTimeAcc."Class (Employee Info)";
                      GrTimeEntry."TA Class (Vacation Reduction)" := GrTimeAcc."Class (Vacation Reduction)";
                      GrTimeEntry."TA Formatting" := GrTimeAcc.Formatting;
                      GrTimeEntry."Generating Function" := GrTimeEntry."Generating Function"::"Period Evaluation";
                      GrTimeEntry."Record protected" := true;
                      GrTimeEntry.Modify;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #90..99
        if GrRemarkLine.FindLast then begin
        #101..140
        #142..147
        */
        //end;


        //Unsupported feature: Code Modification on "FillAbsJournal(PROCEDURE 18)".

        //procedure FillAbsJournal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillAbsJournal

        if GrSetup."GE/Payroll Journal" = GrSetup."GE/Payroll Journal"::"Austria Payroll" then begin
        #4..19
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
        #27..59
        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText030);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..22
          if GrRemarkLine.FindLast then begin
        #24..62
        #64..69
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayCorrJournal(PROCEDURE 46)".

        //procedure FillPayCorrJournal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayCorrJournal

        if GrSetup2."PE/Cancel period.Payroll Int." then begin
        #4..6
            exit;
          end;
        end else begin
          if not GuExpServicesPayExtInt.PayCorrJournalExt(GiProc,GtDestCompany,GcDestJournalName,
             GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,GtFilterPayGroup,
             GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
            exit;
          end;
        end;

        #17..21
        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No." + 1;
        end else begin
          GiProc := 1;
        #29..63
        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText011);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
          case GrSetup."GE/Payroll Journal" of
            GrSetup."GE/Payroll Journal"::"NAPA Sums/Absent Times":
              begin
                GuExpServicesPayAbsFDC.PayPerDatPlus1Dea(GbPerDatPlus1Dea);
                if not GuExpServicesPayAbsFDC.PayCorrJournalNAPA(GiProc,GdFrDat,GdToDat,GtDestCompany,GcDestJournalName,
                    GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,
                    GtFilterPayGroup,GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj,
                    GcFilterTAGroup) then begin
                  exit;
                end;
              end;
            else
              begin
                if not GuExpServicesPayExtInt.PayCorrJournalExt(GiProc,GtDestCompany,GcDestJournalName,
                    GtFilterEmployee,GtFilterDepartment,GtFilterDivision,GtFilterActivity,GtFilterComp,GtFilterPayGroup,
                    GtFilterGroup1,GtFilterGroup2,GtFilterGroup3,GtFilterTimeObj) then begin
                  exit;
                end;
              end;
        #14..24
        if GrRemarkLine.FindLast then begin
        #26..66
        #68..73
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayCorrJournal2(PROCEDURE 77)".

        //procedure FillPayCorrJournal2();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayCorrJournal2

        GbTestintegration := true;
        #4..13
        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No." + 1;
        end else begin
          GiProc := 1;
        #21..55
        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText011);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        if GrRemarkLine.FindLast then begin
        #18..58
        #60..65
        */
        //end;


        //Unsupported feature: Code Modification on "FillAbsCorrJournal(PROCEDURE 47)".

        //procedure FillAbsCorrJournal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillAbsCorrJournal

        if GrSetup2."PE/Cancel TV Absent Days Int." then begin
        #4..25
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
        #33..65
        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText030);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..28
          if GrRemarkLine.FindLast then begin
        #30..68
        #70..75
        */
        //end;


        //Unsupported feature: Code Modification on "FillFDCData(PROCEDURE 11)".

        //procedure FillFDCData();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillFDCData

        GdToDat := GdToDatFDC;

        GwWindowMain.Open(TgField001 + TgField002);

        if PbWithLog then begin
          if not GbTestintegration then begin
            GrRemarkLine.Reset;
            GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
            GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
            if GrRemarkLine.Find('+') then begin
              GiProc := GrRemarkLine."Process No." + 1;
            end else begin
              GiProc := 1;
            end;
          end else begin
            GiProc := 999999;
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            if GrPeriodEntry.Find('-') then begin
              repeat
                GrPeriodEntry.DeleteAll;
              until GrPeriodEntry.Next = 0;
            end;
          end;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrTimeEntry.Reset;
            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
            GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat,GdToDat);
            if GrTimeEntry.Find('-') then begin
              repeat
                LbLoop := false;
                if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                  LbLoop := true;
                end;
                if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                  LbLoop := true;
                end;
                if (GrEmployee."Begin Integration" <> 0D) and (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                  LbLoop := true;
                end;
                if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                  LbLoop := true;
                end;
                if GrEmployee."Integration FDC Inactive" then begin
                  LbLoop := true;
                end;
                if GrTimeEntry."Generating Function" = GrTimeEntry."Generating Function"::"Integrated FDC" then begin
                  LbLoop := true;
                end;
                if not LbLoop then begin
                  if GrTimeEntry."Time Account No." <> '' then begin
                    if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                       (GrTimeAcc."FDC Sum Inactive" = false) and
                       (GrTimeAcc."FDC Integration Active" = true) then begin
                      if not GbTestintegration then begin
                        if GrTimePlan.Get(GrTimeEntry."Employee No.",GrTimeEntry."Current Date") then begin
                          if (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Not Integrated") or
                             (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay") then begin
                            if GrTimePlan."TP/Clocking Status" <> GrTimePlan."TP/Clocking Status"::Unfinished then begin
                              if GrSetup."PE/Filter FDC-Int. Deviating" then begin
                                if GrTimePlan."TP/Clocking Status" <> GrTimePlan."TP/Clocking Status"::Deviating then begin
                                  FillFDCPeriodEntry;
                                end;
                              end else begin
                                FillFDCPeriodEntry;
                              end;
                            end;
                          end else begin
                            if not GrSetup2."PE/Cancel FDC Integration" then begin
                              if (GrTimeAcc."FDC Splitting" = true) and
                                 (GrTimeAcc."FDC-Overh. CC Inactive if Mov." = true) then begin
                                LbFlag := false;
                                GrTimeEntry1.Reset;
                                GrTimeEntry1.SetRange(GrTimeEntry1."Employee No.",GrTimeEntry."Employee No.");
                                GrTimeEntry1.SetRange(GrTimeEntry1."Current Date",GrTimeEntry."Current Date");
                                if GrTimeEntry1.Find('-') then begin
                                  repeat
                                    if GrTimeAcc1.Get(GrTimeEntry1."Time Account No.") then begin
                                      if (GrTimeAcc1."FDC Splitting" = true) and
                                         (GrTimeAcc1."FDC-Overh. CC Inactive if Mov." = true) and
                                         (GrTimeAcc1."FDC Sum Inactive" = false) and
                                         (GrTimeAcc1."FDC Integration Active" = true) then begin
                                        LbFlag := true;
                                        GrPeriodEntry1.Reset;
                                        GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrTimeEntry1."Employee No.");
                                        GrPeriodEntry1.SetRange(GrPeriodEntry1."From Period Date",GrTimeEntry1."Current Date");
                                        GrPeriodEntry1.SetRange(GrPeriodEntry1."Time Account No.",GrTimeEntry1."Time Account No.");
                                        GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",
                                          GrPeriodEntry1."Integration Type"::FDC);
                                        GrPeriodEntry1.SetRange(GrPeriodEntry1."Integrated FDC",true);
                                        if GrPeriodEntry1.Find('-') then begin
                                          LbFlag := false;
                                        end;
                                      end;
                                    end;
                                  until GrTimeEntry1.Next = 0;
                                end;
                                if LbFlag then begin
                                  FillFDCPeriodEntry;
                                end;
                              end;
                            end;
                          end;
                        end;
                      end else begin
                        FillFDCPeriodEntry;
                      end;
                    end;
                  end;
                end;
              until GrTimeEntry.Next = 0;
            end;
            if GrSetup2."PE/Cancel FDC Integration" then begin
              for LiI := 1 to 10000 do begin
                LdmDate[LiI] := 0D;
              end;
              GrPeriodEntry1.Reset;
              GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
              GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::FDC);
              GrPeriodEntry1.SetRange(
                GrPeriodEntry1."Cancel Status FDC",GrPeriodEntry1."Cancel Status FDC"::"Cancel Buffer FDC");
              if GrPeriodEntry1.Find('-') then begin
                repeat
                  LbFlag := false;
                  for LiI := 1 to 10000 do begin
                    if LdmDate[LiI] = GrPeriodEntry1."From Period Date" then begin
                      LiI := 10000;
                      LbFlag := true;
                    end;
                  end;
                  if not LbFlag then begin
                    for LiI := 1 to 10000 do begin
                      if LdmDate[LiI] = 0D then begin
                        LdmDate[LiI] := GrPeriodEntry1."From Period Date";
                        LiI := 10000;
                      end;
                    end;
                  end;
                until GrPeriodEntry1.Next = 0;
              end;
              for LiI := 1 to 10000 do begin
                if LdmDate[LiI] <> 0D then begin
                  GrPeriodEntry1.Reset;
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."From Period Date",LdmDate[LiI]);
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::FDC);
                  GrPeriodEntry1.SetRange(GrPeriodEntry1."Cancel Status FDC",1,2);
                  if GrPeriodEntry1.Find('-') then begin
                    repeat
                      GrPeriodEntry2.Reset;
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Employee No.",GrEmployee."No.");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Process No.",GiProc);
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."From Period Date",GrPeriodEntry1."From Period Date");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Order No.",GrPeriodEntry1."Order No.");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Task No.",GrPeriodEntry1."Task No.");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 1",GrPeriodEntry1."Dimension 1");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 2",GrPeriodEntry1."Dimension 2");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 3",GrPeriodEntry1."Dimension 3");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 4",GrPeriodEntry1."Dimension 4");
                      GrPeriodEntry2.SetRange(GrPeriodEntry2."Time Account No.",GrPeriodEntry1."Time Account No.");
                      if GrPeriodEntry2.Find('-') then begin
                        GrPeriodEntry2."Time Account Value" := GrPeriodEntry2."Time Account Value" +
                          GrPeriodEntry1."Time Account Value" * (-1);
                        GrPeriodEntry2."Cancel Status FDC" := GrPeriodEntry2."Cancel Status FDC"::"Cancelled FDC";
                        GrPeriodEntry2.Modify;
                      end else begin
                        GrPeriodEntry2.Init;
                        GrPeriodEntry2."Employee No." := GrEmployee."No.";
                        GrPeriodEntry2."Process No." := GiProc;
                        GrPeriodEntry2."From Period Date" := GrPeriodEntry1."From Period Date";
                        GrPeriodEntry2."To Period Date" := GrPeriodEntry1."To Period Date";
                        GrPeriodEntry2."Department No." := GrPeriodEntry1."Department No.";
                        GrPeriodEntry2."Order No." := GrPeriodEntry1."Order No.";
                        GrPeriodEntry2."Task No." := GrPeriodEntry1."Task No.";
                        GrPeriodEntry2."Dimension 1" := GrPeriodEntry1."Dimension 1";
                        GrPeriodEntry2."Dimension 2" := GrPeriodEntry1."Dimension 2";
                        GrPeriodEntry2."Dimension 3" := GrPeriodEntry1."Dimension 3";
                        GrPeriodEntry2."Dimension 4" := GrPeriodEntry1."Dimension 4";
                        GrPeriodEntry2."Time Account No." := GrPeriodEntry1."Time Account No.";
                        GrPeriodEntry2."Pay Type" := GrPeriodEntry1."Pay Type";
                        GrPeriodEntry2."TA No. Value Car. Fwd." := GrPeriodEntry1."TA No. Value Car. Fwd.";
                        GrPeriodEntry2."TA No. Added Value" := GrPeriodEntry1."TA No. Added Value";
                        GrPeriodEntry2.Insert;
                        GrPeriodEntry2."Time Account Value" := GrPeriodEntry1."Time Account Value" * (-1);
                        GrPeriodEntry2."Time Account Formatting" := GrPeriodEntry1."Time Account Formatting";
                        GrPeriodEntry2."Payroll Value" := GrPeriodEntry1."Payroll Value";
                        GrPeriodEntry2."Integration Type" := GrPeriodEntry1."Integration Type";
                        GrPeriodEntry2.Company := GrPeriodEntry1.Company;
                        GrPeriodEntry2."Entry Date" := Today;
                        GrPeriodEntry2."Entry Time" := Time;
                        GrPeriodEntry2."Created by User No." := UpperCase(UserId);
                        GrPeriodEntry2."Cancel Status FDC" := GrPeriodEntry2."Cancel Status FDC"::"Cancelled FDC";
                        GrPeriodEntry2.Modify;
                      end;
                      GrPeriodEntry1."Cancel Status FDC" := GrPeriodEntry1."Cancel Status FDC"::"Cancelled FDC";
                      GrPeriodEntry1.Modify;
                    until GrPeriodEntry1.Next = 0;
                  end;
                  GrTimeEntry.Reset;
                  GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                  GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdmDate[LiI]);
                  if GrTimeEntry.Find('-') then begin
                    repeat
                      LbLoop := false;
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Begin Integration" <> 0D) and
                         (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                        LbLoop := true;
                      end;
                      if GrEmployee."Integration FDC Inactive" then begin
                        LbLoop := true;
                      end;
                      if GrTimeEntry."Generating Function" = GrTimeEntry."Generating Function"::"Integrated FDC" then begin
                        LbLoop := true;
                      end;
                      if not LbLoop then begin
                        if GrTimeEntry."Time Account No." <> '' then begin
                          if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                             (GrTimeAcc."FDC Sum Inactive" = false) and
                             (GrTimeAcc."FDC Integration Active" = true) and
                             (GrTimeAcc."FDC-Int. / Cancel inactive" = false) then begin
                            FillFDCPeriodEntry;
                          end;
                        end;
                      end;
                    until GrTimeEntry.Next = 0;
                  end;
                end else begin
                  LiI := 10000;
                end;
              end;
            end;
          until GrEmployee.Next = 0;
        end;

        if PbWithLog then begin
          if not GbTestintegration then begin
            GrRemarkLine.Init;
            GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
            GrRemarkLine."No." := Format(GiProc);
            GrRemarkLine."Line No." := 10000;
            GrRemarkLine.Insert;
            GrRemarkLine."Process No." := GiProc;
            GrRemarkLine."Entry Date" := Today;
            GrRemarkLine."Entry Time" := Time;
            GrRemarkLine."Created by User No." := UpperCase(UserId);
            GrRemarkLine."From Period Date" := GdFrDat;
            GrRemarkLine."To Period Date" := GdToDat;
            GrRemarkLine."Function Code" := TgField019;
            GrRemarkLine."Function Description" := TgField020;
            GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
            if GtDestCompany <> '' then begin
              GrRemarkLine.Company := GtDestCompany;
            end else begin
              GrRemarkLine.Company := CompanyName;
            end;
            GrRemarkLine."Processed Process No." := GiProc;
            GrRemarkLine."Employee Filter" := GtFilterEmployee;
            GrRemarkLine."Department Filter" := GtFilterDepartment;
            GrRemarkLine."Division Filter" := GtFilterDivision;
            GrRemarkLine."Activity Filter" := GtFilterActivity;
            GrRemarkLine."Company Filter" := GtFilterComp;
            GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
            GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
            GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
            GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
            GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
            GrRemarkLine.Modify;
          end;
        end;

        GwWindowMain.Close();

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Process Filter",GiProc);
        GlobalFilterInit;

        if PbWithLog then begin
          Message(TgText010);
        end;

        GdToDat := GdToDatPay;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
            if GrRemarkLine.FindLast then begin
        #13..21
              GrPeriodEntry.DeleteAll;
        #25..29
        #31..39
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrTimeEntry.Reset;
              GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
              GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat,GdToDat);
              if GrTimeEntry.Find('-') then begin
                repeat
                  LbLoop := false;
                  if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."Begin Integration" <> 0D) and (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                    LbLoop := true;
                  end;
                  if GrEmployee."Integration FDC Inactive" then begin
                    LbLoop := true;
                  end;
                  if GrTimeEntry."Generating Function" = GrTimeEntry."Generating Function"::"Integrated FDC" then begin
                    LbLoop := true;
                  end;
                  if not LbLoop then begin
                    if GrTimeEntry."Time Account No." <> '' then begin
                      if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                         (GrTimeAcc."FDC Sum Inactive" = false) and
                         (GrTimeAcc."FDC Integration Active" = true) then begin
                        if not GbTestintegration then begin
                          if GrTimePlan.Get(GrTimeEntry."Employee No.",GrTimeEntry."Current Date") then begin
                            if (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Not Integrated") or
                               (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay") then begin
                              if GrTimePlan."TP/Clocking Status" <> GrTimePlan."TP/Clocking Status"::Unfinished then begin
                                if GrSetup."PE/Filter FDC-Int. Deviating" then begin
                                  if GrTimePlan."TP/Clocking Status" <> GrTimePlan."TP/Clocking Status"::Deviating then begin
                                    FillFDCPeriodEntry;
                                  end;
                                end else begin
        #115..117
                            end else begin
                              if not GrSetup2."PE/Cancel FDC Integration" then begin
                                if (GrTimeAcc."FDC Splitting" = true) and
                                   (GrTimeAcc."FDC-Overh. CC Inactive if Mov." = true) then begin
                                  LbFlag := false;
                                  GrTimeEntry1.Reset;
                                  GrTimeEntry1.SetRange(GrTimeEntry1."Employee No.",GrTimeEntry."Employee No.");
                                  GrTimeEntry1.SetRange(GrTimeEntry1."Current Date",GrTimeEntry."Current Date");
                                  if GrTimeEntry1.Find('-') then begin
                                    repeat
                                      if GrTimeAcc1.Get(GrTimeEntry1."Time Account No.") then begin
                                        if (GrTimeAcc1."FDC Splitting" = true) and
                                           (GrTimeAcc1."FDC-Overh. CC Inactive if Mov." = true) and
                                           (GrTimeAcc1."FDC Sum Inactive" = false) and
                                           (GrTimeAcc1."FDC Integration Active" = true) then begin
                                          LbFlag := true;
                                          GrPeriodEntry1.Reset;
                                          GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrTimeEntry1."Employee No.");
                                          GrPeriodEntry1.SetRange(GrPeriodEntry1."From Period Date",GrTimeEntry1."Current Date");
                                          GrPeriodEntry1.SetRange(GrPeriodEntry1."Time Account No.",GrTimeEntry1."Time Account No.");
                                          GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",
                                            GrPeriodEntry1."Integration Type"::FDC);
                                          GrPeriodEntry1.SetRange(GrPeriodEntry1."Integrated FDC",true);
                                          if GrPeriodEntry1.Find('-') then begin
                                            LbFlag := false;
                                          end;
                                        end;
                                      end;
                                    until GrTimeEntry1.Next = 0;
                                  end;
                                  if LbFlag then begin
                                    FillFDCPeriodEntry;
                                  end;
                                end;
                              end;
                            end;
                          end;
                        end else begin
                          FillFDCPeriodEntry;
                        end;
        #123..125
                until GrTimeEntry.Next = 0;
              end;
              if GrSetup2."PE/Cancel FDC Integration" then begin
                for LiI := 1 to 10000 do begin
                  LdmDate[LiI] := 0D;
                end;
                GrPeriodEntry1.Reset;
                GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
                GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::FDC);
                GrPeriodEntry1.SetRange(
                  GrPeriodEntry1."Cancel Status FDC",GrPeriodEntry1."Cancel Status FDC"::"Cancel Buffer FDC");
                if GrPeriodEntry1.Find('-') then begin
                  repeat
                    LbFlag := false;
                    for LiI := 1 to 10000 do begin
                      if LdmDate[LiI] = GrPeriodEntry1."From Period Date" then begin
                        LiI := 10000;
                        LbFlag := true;
                      end;
                    end;
                    if not LbFlag then begin
                      for LiI := 1 to 10000 do begin
                        if LdmDate[LiI] = 0D then begin
                          LdmDate[LiI] := GrPeriodEntry1."From Period Date";
                          LiI := 10000;
                        end;
                      end;
                    end;
                  until GrPeriodEntry1.Next = 0;
                end;
                for LiI := 1 to 10000 do begin
                  if LdmDate[LiI] <> 0D then begin
                    GrPeriodEntry1.Reset;
                    GrPeriodEntry1.SetRange(GrPeriodEntry1."Employee No.",GrEmployee."No.");
                    GrPeriodEntry1.SetRange(GrPeriodEntry1."From Period Date",LdmDate[LiI]);
                    GrPeriodEntry1.SetRange(GrPeriodEntry1."Integration Type",GrPeriodEntry1."Integration Type"::FDC);
                    GrPeriodEntry1.SetRange(GrPeriodEntry1."Cancel Status FDC",1,2);
                    if GrPeriodEntry1.Find('-') then begin
                      repeat
                        GrPeriodEntry2.Reset;
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Employee No.",GrEmployee."No.");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Process No.",GiProc);
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."From Period Date",GrPeriodEntry1."From Period Date");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Order No.",GrPeriodEntry1."Order No.");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Task No.",GrPeriodEntry1."Task No.");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 1",GrPeriodEntry1."Dimension 1");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 2",GrPeriodEntry1."Dimension 2");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 3",GrPeriodEntry1."Dimension 3");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Dimension 4",GrPeriodEntry1."Dimension 4");
                        GrPeriodEntry2.SetRange(GrPeriodEntry2."Time Account No.",GrPeriodEntry1."Time Account No.");
                        if GrPeriodEntry2.Find('-') then begin
                          GrPeriodEntry2."Time Account Value" := GrPeriodEntry2."Time Account Value" +
                            GrPeriodEntry1."Time Account Value" * (-1);
                          GrPeriodEntry2."Cancel Status FDC" := GrPeriodEntry2."Cancel Status FDC"::"Cancelled FDC";
                          GrPeriodEntry2.Modify;
                        end else begin
                          GrPeriodEntry2.Init;
                          GrPeriodEntry2."Employee No." := GrEmployee."No.";
                          GrPeriodEntry2."Process No." := GiProc;
                          GrPeriodEntry2."From Period Date" := GrPeriodEntry1."From Period Date";
                          GrPeriodEntry2."To Period Date" := GrPeriodEntry1."To Period Date";
                          GrPeriodEntry2."Department No." := GrPeriodEntry1."Department No.";
                          GrPeriodEntry2."Order No." := GrPeriodEntry1."Order No.";
                          GrPeriodEntry2."Task No." := GrPeriodEntry1."Task No.";
                          GrPeriodEntry2."Dimension 1" := GrPeriodEntry1."Dimension 1";
                          GrPeriodEntry2."Dimension 2" := GrPeriodEntry1."Dimension 2";
                          GrPeriodEntry2."Dimension 3" := GrPeriodEntry1."Dimension 3";
                          GrPeriodEntry2."Dimension 4" := GrPeriodEntry1."Dimension 4";
                          GrPeriodEntry2."Time Account No." := GrPeriodEntry1."Time Account No.";
                          GrPeriodEntry2."Pay Type" := GrPeriodEntry1."Pay Type";
                          GrPeriodEntry2."TA No. Value Car. Fwd." := GrPeriodEntry1."TA No. Value Car. Fwd.";
                          GrPeriodEntry2."TA No. Added Value" := GrPeriodEntry1."TA No. Added Value";
                          GrPeriodEntry2.Insert;
                          GrPeriodEntry2."Time Account Value" := GrPeriodEntry1."Time Account Value" * (-1);
                          GrPeriodEntry2."Time Account Formatting" := GrPeriodEntry1."Time Account Formatting";
                          GrPeriodEntry2."Payroll Value" := GrPeriodEntry1."Payroll Value";
                          GrPeriodEntry2."Integration Type" := GrPeriodEntry1."Integration Type";
                          GrPeriodEntry2.Company := GrPeriodEntry1.Company;
                          GrPeriodEntry2."Entry Date" := Today;
                          GrPeriodEntry2."Entry Time" := Time;
                          GrPeriodEntry2."Created by User No." := UpperCase(UserId);
                          GrPeriodEntry2."Cancel Status FDC" := GrPeriodEntry2."Cancel Status FDC"::"Cancelled FDC";
                          GrPeriodEntry2.Modify;
                        end;
                        GrPeriodEntry1."Cancel Status FDC" := GrPeriodEntry1."Cancel Status FDC"::"Cancelled FDC";
                        GrPeriodEntry1.Modify;
                      until GrPeriodEntry1.Next = 0;
                    end;
                    GrTimeEntry.Reset;
                    GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                    GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdmDate[LiI]);
                    if GrTimeEntry.Find('-') then begin
                      repeat
                        LbLoop := false;
                        if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeEntry."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeEntry."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."Begin Integration" <> 0D) and
                           (GrEmployee."Begin Integration" > GrTimeEntry."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeEntry."Current Date") then begin
                          LbLoop := true;
                        end;
                        if GrEmployee."Integration FDC Inactive" then begin
                          LbLoop := true;
                        end;
                        if GrTimeEntry."Generating Function" = GrTimeEntry."Generating Function"::"Integrated FDC" then begin
                          LbLoop := true;
                        end;
                        if not LbLoop then begin
                          if GrTimeEntry."Time Account No." <> '' then begin
                            if (GrTimeAcc.Get(GrTimeEntry."Time Account No.") = true) and
                               (GrTimeAcc."FDC Sum Inactive" = false) and
                               (GrTimeAcc."FDC Integration Active" = true) and
                               (GrTimeAcc."FDC-Int. / Cancel inactive" = false) then begin
                              FillFDCPeriodEntry;
        #118..120
                      until GrTimeEntry.Next = 0;
                    end;
                  end else begin
                    LiI := 10000;
                  end;
        #254..300
        #302..313
        */
        //end;


        //Unsupported feature: Code Modification on "FillFDCPeriodEntry(PROCEDURE 13)".

        //procedure FillFDCPeriodEntry();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillFDCPeriodEntry

        if GrSetup2."PE/Reject Order-Matchcode" <> '' then begin
        #4..19
          if GrTimeEntry."Order No." = 'C' then begin
            exit;
          end;
          for LiI := 1 to 160 do begin
            if GrTimeEntry."Order No." = 'C' + Format(LiI) then begin
              exit;
            end;
        #27..236
            GrPeriodEntry.Modify;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..22
          for LiI := 1 to 400 do begin
        #24..239
        */
        //end;


        //Unsupported feature: Code Modification on "FillFDCJournal(PROCEDURE 10)".

        //procedure FillFDCJournal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillFDCJournal

        GdToDat := GdToDatFDC;
        #4..10
        GrRemarkLine.Reset;
        GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
        GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
        if GrRemarkLine.Find('+') then begin
          GiProc := GrRemarkLine."Process No." + 1;
        end else begin
          GiProc := 1;
        #18..54
        Message(TgText012);

        GdToDat := GdToDatPay;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..13
        if GrRemarkLine.FindLast then begin
        #15..57
        */
        //end;


        //Unsupported feature: Code Modification on "FillPayDataIndividual(PROCEDURE 21)".

        //procedure FillPayDataIndividual();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPayDataIndividual

        GwWindowMain.Open(TgField001 + TgField002);

        if not GbTestintegration then begin
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
        #13..15
          GrPeriodEntry.Reset;
          GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
          if GrPeriodEntry.Find('-') then begin
            repeat
              GrPeriodEntry.DeleteAll;
            until GrPeriodEntry.Next = 0;
          end;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        #30..43
                end;
              end;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);
        #50..79
                        if GrTimeAcc."Pay Type Individual" <> '' then begin
                          if (GrEmployee."Payroll/Absent Int. Inactive" = false) and (GrEmployee."Payroll Integration Inactive" = false)
        or
                             (GrEmployee."Summary of payroll data active" = true) then begin
                            FillPayPeriodEntry(GrTimeAcc."Pay Type Individual",'','');
                          end;
                        end;
        #87..131
        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Process Filter",GiProc);
        GlobalFilterInit;
        Message(TgText009);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
          if GrRemarkLine.FindLast then begin
        #10..18
            GrPeriodEntry.DeleteAll;
        #22..25
        #27..46
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
        #47..82
                             (GrEmployee."Summary of payroll data Active" = true) then begin
        #84..134
        #136..142
        */
        //end;


        //Unsupported feature: Code Modification on "FillPercDivideOrder(PROCEDURE 65)".

        //procedure FillPercDivideOrder();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPercDivideOrder

        if not GrSetup."TP/FDC Splitting" then begin
        #4..18
                GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat);
                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Ref/perc. Order-Split.");
                if GrTimeEntry.Find('-') then begin
                  repeat
                    GrTimeEntry.DeleteAll;
                  until GrTimeEntry.Next = 0;
                end;
                LnVal := 0;
                for LiI := 1 to 100 do begin
        #28..102
        end;
        GwWindowMain.Close();
        Message(TgText056);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..21
                  GrTimeEntry.DeleteAll;
        #25..105
        */
        //end;


        //Unsupported feature: Code Modification on "FillPercDivideDept(PROCEDURE 49)".

        //procedure FillPercDivideDept();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillPercDivideDept

        if not GrSetup."TP/Department Splitting" then begin
        #4..18
                GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat);
                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."TA No. Ref/perc. Splitting");
                if GrTimeEntry.Find('-') then begin
                  repeat
                    GrTimeEntry.DeleteAll;
                  until GrTimeEntry.Next = 0;
                end;
                LnVal := 0;
                for LiI := 1 to 100 do begin
        #28..121
        end;
        GwWindowMain.Close();
        Message(TgText056);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..21
                  GrTimeEntry.DeleteAll;
        #25..124
        */
        //end;


        //Unsupported feature: Code Modification on "FillProzBonusDept(PROCEDURE 50)".

        //procedure FillProzBonusDept();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillProzBonusDept

        GwWindowMain.Open(TgField001 + TgField002);
        #4..13
              GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrDepartment."Org-Form Code");
              GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrDepartment."Bonus Time Account Destination");
              if GrTimeEntry.Find('-') then begin
                repeat
                  GrTimeEntry.DeleteAll;
                until GrTimeEntry.Next = 0;
              end;
            end;
          until GrDepartment.Next = 0;
        #23..133
        end;
        GwWindowMain.Close();
        Message(TgText052);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
                GrTimeEntry.DeleteAll;
        #20..136
        */
        //end;


        //Unsupported feature: Code Modification on "FillBonusMAUL(PROCEDURE 71)".

        //procedure FillBonusMAUL();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillBonusMAUL

        GwWindowMain.Open(TgField001 + TgField002);
        #4..16
              GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdFrDat,GdToDat);
              GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrDepartment."Bonus Time Account Destination");
              if GrTimeEntry.Find('-') then begin
                repeat
                  GrTimeEntry.DeleteAll;
                until GrTimeEntry.Next = 0;
              end;
            end;
          until GrDepartment.Next = 0;
        #26..256
        end;
        GwWindowMain.Close();
        Message(TgText063);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19
                GrTimeEntry.DeleteAll;
        #23..259
        */
        //end;


        //Unsupported feature: Code Modification on "AnalFDCSumsProj(PROCEDURE 26)".

        //procedure AnalFDCSumsProj();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //AnalFDCSumsProj

        GwWindowMain.Open(TgField003 + TgField005);
        #4..7

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrTimeEntry.Reset;
        #17..58
        end else begin
          Message(TgText022);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
          GrVarRec.DeleteAll;
        #14..61
        */
        //end;


        //Unsupported feature: Code Modification on "AnalFDCDetailProj(PROCEDURE 27)".

        //procedure AnalFDCDetailProj();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //AnalFDCDetailProj

        GwWindowMain.Open(TgField003 + TgField005);
        #4..7

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrTimeEntry.Reset;
        #17..56
        end else begin
          Message(TgText022);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
          GrVarRec.DeleteAll;
        #14..59
        */
        //end;


        //Unsupported feature: Code Modification on "AnalFDCSumsGRP(PROCEDURE 34)".

        //procedure AnalFDCSumsGRP();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //AnalFDCSumsGRP

        GwWindowMain.Open(TgField003 + TgField005);
        #4..7

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrTimeClock.Reset;
        #17..148
        end else begin
          Message(TgText022);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
          GrVarRec.DeleteAll;
        #14..151
        */
        //end;


        //Unsupported feature: Code Modification on "AnalFDCDetailGRP(PROCEDURE 33)".

        //procedure AnalFDCDetailGRP();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //AnalFDCDetailGRP

        GwWindowMain.Open(TgField003 + TgField005);
        #4..7

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrTimeClock.Reset;
        #17..100
        end else begin
          Message(TgText022);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
          GrVarRec.DeleteAll;
        #14..103
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiClockNum) (VariableCollection) on "FillIndivEMSBuchungsdaten(PROCEDURE 14)".



        //Unsupported feature: Code Modification on "FillIndivEMSBuchungsdaten(PROCEDURE 14)".

        //procedure FillIndivEMSBuchungsdaten();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivEMSBuchungsdaten

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;
        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        if not GbTestintegration then begin
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
        end else begin
          GiProc := 999999;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            if (PcATS = TgText049) or ((PcATS = TgText050) and (GrEmployee."Division No." <> '900')) then begin
              LdDate := GdFrDat;
              repeat
                LiClocNum := 0;
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                if GrTimeClock.Find('-') then begin
                  repeat
                    LbLoop := false;
                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."Begin Integration" <> 0D) and
                       (GrEmployee."Begin Integration" > GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if not LbLoop then begin
                      if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                         (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                         (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                        if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                           GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                          LtRec := PadStr(GrEmployee."No.",8);
                          LiDay := Date2DMY(GrTimeClock."Current Date",1);
                          LtField := Format(LiDay);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LiYear := Date2DMY(GrTimeClock."Current Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '0805';
                          LtRec := LtRec + PadStr(Format(GrTimeClock."Coming Clocking Actual"),5);
                          LtRec := LtRec + PadStr(Format(GrTimeClock."Leaving Clocking Actual"),5);
                          LtRec := LtRec + ' ';
                          LxFilesendDat.Write(LtRec);
                        end;
                      end;
                      if (GrTimeClock."Break Clocking Actual" <> 0T) and
                         (GrTimeClock."Break Source" <> GrTimeClock."Break Source"::"Deleted Clocking") then begin
                        LiClocNum := LiClocNum + 1;
                        LzmClock[LiClocNum] := GrTimeClock."Break Clocking Actual";
                        LcmRef[LiClocNum] := GrTimeClock."Break Ref. Actual";
                      end;
                    end;
                  until GrTimeClock.Next = 0;
                end;
                LiI := 1;
                LbExit := false;
                repeat
                  if LiI + 1 > LiClocNum then begin
                    LbExit := true;
                  end;
                  if not LbExit then begin
                    if (LzmClock[LiI] <> 0T) and (LzmClock[LiI + 1] <> 0T) then begin
                      if GuStdServices.TvTimeDiff(LzmClock[LiI],LcmRef[LiI],
                         LzmClock[LiI + 1],LcmRef[LiI + 1]) > 0 then begin
                        LtRec := PadStr(GrEmployee."No.",8);
                        LiDay := Date2DMY(GrTimeClock."Current Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiYear := Date2DMY(GrTimeClock."Current Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '0805';
                        LtRec := LtRec + PadStr(Format(LzmClock[LiI]),5);
                        LtRec := LtRec + PadStr(Format(LzmClock[LiI + 1]),5);
                        LtRec := LtRec + ' ';
                        LxFilesendDat.Write(LtRec);
                      end;
                    end;
                  end;
                  LiI := LiI + 2;
                until LbExit = true;
                LdDate := LdDate + 1;
              until LdDate > GdToDat;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField023;
          GrRemarkLine."Function Description" := TgField024;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProc;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText020);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
          if GrRemarkLine.FindLast then begin
        #18..26
        #28..34
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              if (PcATS = TgText049) or ((PcATS = TgText050) and (GrEmployee."Division No." <> '900')) then begin
                LdDate := GdFrDat;
                repeat
                  LiClockNum := 0;
                  GrTimeClock.Reset;
                  GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                  GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                  if GrTimeClock.Find('-') then begin
                    repeat
                      LbLoop := false;
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Begin Integration" <> 0D) and
                         (GrEmployee."Begin Integration" > GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if not LbLoop then begin
                        if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                           (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                           (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                          if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                             GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                            LtRec := PadStr(GrEmployee."No.",8);
                            LiDay := Date2DMY(GrTimeClock."Current Date",1);
                            LtField := Format(LiDay);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField;
                            LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField;
                            LiYear := Date2DMY(GrTimeClock."Current Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField;
                            LtRec := LtRec + '0805';
                            LtRec := LtRec + PadStr(Format(GrTimeClock."Coming Clocking Actual"),5);
                            LtRec := LtRec + PadStr(Format(GrTimeClock."Leaving Clocking Actual"),5);
                            LtRec := LtRec + ' ';
                            LxFilesendDat.Write(LtRec);
                          end;
                        end;
                        if (GrTimeClock."Break Clocking Actual" <> 0T) and
                           (GrTimeClock."Break Source" <> GrTimeClock."Break Source"::"Deleted Clocking") then begin
                          LiClockNum := LiClockNum + 1;
                          LzmClock[LiClockNum] := GrTimeClock."Break Clocking Actual";
                          LcmRef[LiClockNum] := GrTimeClock."Break Ref. Actual";
                        end;
                      end;
                    until GrTimeClock.Next = 0;
                  end;
                  LiI := 1;
                  LbExit := false;
                  repeat
                    if LiI + 1 > LiClockNum then begin
                      LbExit := true;
                    end;
                    if not LbExit then begin
                      if (LzmClock[LiI] <> 0T) and (LzmClock[LiI + 1] <> 0T) then begin
                        if GuStdServices.TvTimeDiff(LzmClock[LiI],LcmRef[LiI],
                           LzmClock[LiI + 1],LcmRef[LiI + 1]) > 0 then begin
        #66..85
                          LtRec := LtRec + PadStr(Format(LzmClock[LiI]),5);
                          LtRec := LtRec + PadStr(Format(LzmClock[LiI + 1]),5);
        #88..91
                    end;
                    LiI := LiI + 2;
                  until LbExit = true;
                  LdDate := LdDate + 1;
                until LdDate > GdToDat;
              end;
        #142..188
        #190..195
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivEMSSalden(PROCEDURE 16)".

        //procedure FillIndivEMSSalden();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivEMSSalden

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;
        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        if not GbTestintegration then begin
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
        end else begin
          GiProc := 999999;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            if (PcATS = TgText049) or ((PcATS = TgText050) and (GrEmployee."Division No." <> '900')) then begin
              LdDate := GdFrDat;
              repeat
                GrTimeEntry.Reset;
                GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'5');
                if GrTimeEntry.Find('-') then begin
                  GrTimeClock.Reset;
                  GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                  GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                  if GrTimeClock.Find('-') then begin
                    repeat
                      LbLoop := false;
                      if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."Begin Integration" <> 0D) and
                         (GrEmployee."Begin Integration" > GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeClock."Current Date") then begin
                        LbLoop := true;
                      end;
                      if not LbLoop then begin
                        if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                           (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                           (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                          if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                             GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                            LtRec := PadStr(GrEmployee."No.",8) + ';';
                            LiDay := Date2DMY(GrTimeClock."Current Date",1);
                            LtField := Format(LiDay);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField;
                            LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField;
                            LiYear := Date2DMY(GrTimeClock."Current Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + ';';
                            LtRec := LtRec + PadStr(Format(GrTimeClock."Coming Clocking Actual"),5) + ';';
                            LtRec := LtRec + PadStr(Format(GrTimeClock."Leaving Clocking Actual"),5) + ';';
                            LnBal := 0;
                            GrTimeEntry.Reset;
                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                            GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'1010');
                            if GrTimeEntry.Find('-') then begin
                              LnBal := GrTimeEntry."Time Account Value";
                            end;
                            LtRec := LtRec + Format(LnBal);
                            LxFilesendDat.Write(LtRec);
                          end;
                        end;
                      end;
                    until GrTimeClock.Next = 0;
                  end;
                end;
                LdDate := LdDate + 1;
              until LdDate > GdToDat;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField025;
          GrRemarkLine."Function Description" := TgField026;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProc;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText020);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
          if GrRemarkLine.FindLast then begin
        #18..26
        #28..34
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              if (PcATS = TgText049) or ((PcATS = TgText050) and (GrEmployee."Division No." <> '900')) then begin
                LdDate := GdFrDat;
                repeat
                  GrTimeEntry.Reset;
                  GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                  GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                  GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'5');
                  if GrTimeEntry.Find('-') then begin
                    GrTimeClock.Reset;
                    GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                    GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                    if GrTimeClock.Find('-') then begin
                      repeat
                        LbLoop := false;
                        if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."Begin Integration" <> 0D) and
                           (GrEmployee."Begin Integration" > GrTimeClock."Current Date") then begin
                          LbLoop := true;
                        end;
                        if (GrEmployee."End Integration" <> 0D) and (GrEmployee."End Integration" < GrTimeClock."Current Date") then begin
                          LbLoop := true;
                        end;
                        if not LbLoop then begin
                          if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                             (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                             (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                            if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                               GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                              LtRec := PadStr(GrEmployee."No.",8) + ';';
                              LiDay := Date2DMY(GrTimeClock."Current Date",1);
                              LtField := Format(LiDay);
                              while StrLen(LtField) < 2 do begin
                                LtField := '0' + LtField;
                              end;
                              LtRec := LtRec + LtField;
                              LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                              LtField := Format(LiMonth);
                              while StrLen(LtField) < 2 do begin
                                LtField := '0' + LtField;
                              end;
                              LtRec := LtRec + LtField;
                              LiYear := Date2DMY(GrTimeClock."Current Date",3);
                              LtField := Format(LiYear);
                              while StrLen(LtField) < 2 do begin
                                LtField := '0' + LtField;
                              end;
                              LtRec := LtRec + LtField + ';';
                              LtRec := LtRec + PadStr(Format(GrTimeClock."Coming Clocking Actual"),5) + ';';
                              LtRec := LtRec + PadStr(Format(GrTimeClock."Leaving Clocking Actual"),5) + ';';
                              LnBal := 0;
                              GrTimeEntry.Reset;
                              GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                              GrTimeEntry.SetRange(GrTimeEntry."Current Date",LdDate);
                              GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'1010');
                              if GrTimeEntry.Find('-') then begin
                                LnBal := GrTimeEntry."Time Account Value";
                              end;
                              LtRec := LtRec + Format(LnBal);
                              LxFilesendDat.Write(LtRec);
                            end;
                          end;
                        end;
                      until GrTimeClock.Next = 0;
                    end;
                  end;
                  LdDate := LdDate + 1;
                until LdDate > GdToDat;
              end;
        #109..155
        #157..162
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivPIKADatevLohn(PROCEDURE 17)".

        //procedure FillIndivPIKADatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivPIKADatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Path/File Licence.Dat" <> '' then begin
          LxFilesendDat3.CreateTempFile;
          LtFilename3 := LxFilesendDat3.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);
        LxFilesendDat3.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;
        LbFirst3 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrPeriodEntry."Time Account No." <> '' then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) and (GrEmployee."Group No. 3" = '100') then begin
                          LbFirst1 := false;
                          LtRec := '21331;100;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat1.Write(LtRec);
                        end;

                        if (LbFirst2 = true) and (GrEmployee."Group No. 3" = '115') then begin
                          LbFirst2 := false;
                          LtRec := '21331;115;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat2.Write(LtRec);
                        end;

                        if (LbFirst3 = true) and (GrEmployee."Group No. 3" = '135') then begin
                          LbFirst3 := false;
                          LtRec := '21331;135;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat3.Write(LtRec);
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        LtRec := LtRec + Format(GrPeriodEntry."Time Account Value") + ';';
                        LtRec := LtRec + GrEmployee."Department No." + ';';

                        if GrEmployee."Group No. 3" = '100' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Group No. 3" = '115' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;
                        if GrEmployee."Group No. 3" = '135' then begin
                          LxFilesendDat3.Write(LtRec);
                        end;

                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        LxFilesendDat3.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Path/File Licence.Dat");
        LxFilesendDat3.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..36
        #38..46
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrPeriodEntry."Time Account No." <> '' then begin
                      if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                        if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                           (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                          if (LbFirst1 = true) and (GrEmployee."Group No. 3" = '100') then begin
                            LbFirst1 := false;
                            LtRec := '21331;100;';
                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + '/';
                            LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + ';';
                            LxFilesendDat1.Write(LtRec);
                          end;

                          if (LbFirst2 = true) and (GrEmployee."Group No. 3" = '115') then begin
                            LbFirst2 := false;
                            LtRec := '21331;115;';
                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + '/';
                            LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + ';';
                            LxFilesendDat2.Write(LtRec);
                          end;

                          if (LbFirst3 = true) and (GrEmployee."Group No. 3" = '135') then begin
                            LbFirst3 := false;
                            LtRec := '21331;135;';
                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + '/';
                            LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + ';';
                            LxFilesendDat3.Write(LtRec);
                          end;

                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                            LtRec := GrEmployee."No." + ';';
                          end;
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                          LtRec := LtRec + Format(GrPeriodEntry."Time Account Value") + ';';
                          LtRec := LtRec + GrEmployee."Department No." + ';';

                          if GrEmployee."Group No. 3" = '100' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                          if GrEmployee."Group No. 3" = '115' then begin
                            LxFilesendDat2.Write(LtRec);
                          end;
                          if GrEmployee."Group No. 3" = '135' then begin
                            LxFilesendDat3.Write(LtRec);
                          end;

                        end;
        #134..136
                until GrPeriodEntry.Next = 0;
              end;
        #139..147
          if GrRemarkLine.FindLast then begin
        #149..202
        #204..209
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivUNIDatevLohn(PROCEDURE 51)".

        //procedure FillIndivUNIDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivUNIDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 then begin
                        LbFirst1 := false;
                        LtRec := '21331;100;';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';';
                        LxFilesendDat1.Write(LtRec);
                      end;

                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      LtRec := LtRec + Format(GrPeriodEntry."Time Account Value") + ';';
                      LtRec := LtRec + GrEmployee."Department No." + ';';

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 then begin
                          LbFirst1 := false;
                          LtRec := '21331;100;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat1.Write(LtRec);
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        LtRec := LtRec + Format(GrPeriodEntry."Time Account Value") + ';';
                        LtRec := LtRec + GrEmployee."Department No." + ';';

                        LxFilesendDat1.Write(LtRec);

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #73..81
          if GrRemarkLine.FindLast then begin
        #83..128
        #130..135
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivFISTaylorix(PROCEDURE 20)".



        //Unsupported feature: Code Modification on "FillIndivFISTaylorix(PROCEDURE 20)".

        //procedure FillIndivFISTaylorix();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivFISTaylorix

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 then begin
                        LbFirst1 := false;
                        LtRec := '267060;6400';
                        LxFilesendDat1.Write(LtRec);
                        LtRec := 'VKZ;LVB_PERS;LVB_LA;LVB_STD;LVB_BETR;LVB_TAG;LVB_LSATZ;LVB_ZUSCH;';
                        LtRec := LtRec + 'LVB_KOST;LVB_SZAEHL;LVB_BAUST;LVB_EINH;LVB_LG;LVB_RUEST;';
                        LtRec := LtRec + 'LVB_MENGE;LVB_VORGE;LVB_VKEZI';
                        LxFilesendDat1.Write(LtRec);
                      end;

                      LtRec := 'A' + ';';
                      LtRec := LtRec + GrEmployee."No." + ';';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      LtRec := LtRec + Format(Round(GrPeriodEntry."Time Account Value",0.01));
                      LtRec := LtRec + ';;;;;;;;;;;;;';

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField029;
          GrRemarkLine."Function Description" := TgField030;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 then begin
                          LbFirst1 := false;
                          LtRec := '267060;6400';
                          LxFilesendDat1.Write(LtRec);
                          LtRec := 'VKZ;LVB_PERS;LVB_LA;LVB_STD;LVB_BETR;LVB_TAG;LVB_LSATZ;LVB_ZUSCH;';
                          LtRec := LtRec + 'LVB_KOST;LVB_SZAEHL;LVB_BAUST;LVB_EINH;LVB_LG;LVB_RUEST;';
                          LtRec := LtRec + 'LVB_MENGE;LVB_VORGE;LVB_VKEZI';
                          LxFilesendDat1.Write(LtRec);
                        end;

                        LtRec := 'A' + ';';
                        LtRec := LtRec + GrEmployee."No." + ';';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        LtRec := LtRec + Format(Round(GrPeriodEntry."Time Account Value",0.01));
                        LtRec := LtRec + ';;;;;;;;;;;;;';

                        LxFilesendDat1.Write(LtRec);

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #62..70
          if GrRemarkLine.FindLast then begin
        #72..117
        #119..124
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivHEISoftResearch(PROCEDURE 23)".



        //Unsupported feature: Code Modification on "FillIndivHEISoftResearch(PROCEDURE 23)".

        //procedure FillIndivHEISoftResearch();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHEISoftResearch

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LcEmplNo := GrEmployee."No.";
                      while StrLen(LcEmplNo) < 6 do begin
                        LcEmplNo := '0' + LcEmplNo;
                      end;
                      LtRec := LcEmplNo;

                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;
                      LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;

                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;
                      LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;

                      LtField := GrPeriodEntry."Pay Type";
                      if StrLen(LtField) > 3 then begin
                        LtField := PadStr(LtField,3);
                      end;
                      while StrLen(LtField) < 3 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField;
                      LtRec := LtRec + '99';
                      LtRec := LtRec + '+';

                      LnDecimal1 := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal1 <> 0 then begin
                        LnDecimal2 := Round(LnDecimal1,1);
                        if LnDecimal2 = LnDecimal1 then begin
                          LtText := Format(LnDecimal1);
                          while StrLen(LtText) < 8 do begin
                            LtText := '0' + LtText;
                          end;
                          LtText := LtText + '.000';
                        end else begin
                          LnDecimal2 := Round(LnDecimal1*10,1);
                          if LnDecimal2 = LnDecimal1*10 then begin
                            LtText := Format(LnDecimal1);
                            while StrLen(LtText) < 10 do begin
                              LtText := '0' + LtText;
                            end;
                            LtText := LtText + '00';
                          end else begin
                            LtText := Format(LnDecimal1);
                            while StrLen(LtText) < 11 do begin
                              LtText := '0' + LtText;
                            end;
                            LtText := LtText + '0';
                          end;
                        end;
                      end else begin
                        LtText := '00000000.000';
                      end;
                      LtText := ConvertStr(LtText,',','.');
                      LtRec := LtRec + LtText;

                      LtRec := LtRec + '+00000000.00';
                      LtRec := LtRec + '+00000000.00';
                      LtRec := LtRec + '        ';
                      LtRec := LtRec + '            ';
                      LtRec := LtRec + '+00000000.00';
                      LtRec := LtRec + '                               ';

                      LxFilesendDat1.Write(PadStr(LtRec,127));

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField031;
          GrRemarkLine."Function Description" := TgField032;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LcEmplNo := GrEmployee."No.";
                        while StrLen(LcEmplNo) < 6 do begin
                          LcEmplNo := '0' + LcEmplNo;
                        end;
                        LtRec := LcEmplNo;

                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;

                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;

                        LtField := GrPeriodEntry."Pay Type";
                        if StrLen(LtField) > 3 then begin
                          LtField := PadStr(LtField,3);
                        end;
                        while StrLen(LtField) < 3 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '99';
                        LtRec := LtRec + '+';

                        LnDecimal1 := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal1 <> 0 then begin
                          LnDecimal2 := Round(LnDecimal1,1);
                          if LnDecimal2 = LnDecimal1 then begin
                            LtText := Format(LnDecimal1);
                            while StrLen(LtText) < 8 do begin
                              LtText := '0' + LtText;
                            end;
                            LtText := LtText + '.000';
                          end else begin
                            LnDecimal2 := Round(LnDecimal1*10,1);
                            if LnDecimal2 = LnDecimal1*10 then begin
                              LtText := Format(LnDecimal1);
                              while StrLen(LtText) < 10 do begin
                                LtText := '0' + LtText;
                              end;
                              LtText := LtText + '00';
                            end else begin
                              LtText := Format(LnDecimal1);
                              while StrLen(LtText) < 11 do begin
                                LtText := '0' + LtText;
                              end;
                              LtText := LtText + '0';
                            end;
                          end;
                        end else begin
                          LtText := '00000000.000';
                        end;
                        LtText := ConvertStr(LtText,',','.');
                        LtRec := LtRec + LtText;

                        LtRec := LtRec + '+00000000.00';
                        LtRec := LtRec + '+00000000.00';
                        LtRec := LtRec + '        ';
                        LtRec := LtRec + '            ';
                        LtRec := LtRec + '+00000000.00';
                        LtRec := LtRec + '                               ';

                        LxFilesendDat1.Write(PadStr(LtRec,127));

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #137..145
          if GrRemarkLine.FindLast then begin
        #147..192
        #194..199
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivHEISoftFehl(PROCEDURE 25)".



        //Unsupported feature: Code Modification on "FillIndivHEISoftFehl(PROCEDURE 25)".

        //procedure FillIndivHEISoftFehl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHEISoftFehl

        if GrSetup."CC/Payroll Dest. Path/Cau.Abs." <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivHEISoftFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivHEISoftFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivHEISoftFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivHEISoftFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivHEISoftFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivHEISoftFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivHEISoftFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivHEISoftFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if GrCalendar."TA No. Public Holiday" <> '' then begin
                  if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
                          end;
                        end;
                      end;
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivHEISoftFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(PadStr(LtRec,127));
                        end;
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Cau.Abs.");
        LxFilesendDat1.Close;

        Commit;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        #20..28
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivHEISoftFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
        #152..154
                      end else begin
                        LtRec := FillIndivHEISoftFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #49..61
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivHEISoftFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #48..50
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivHEISoftFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #78..81
        #62..67
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivHEISoftFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #108..112
        #114..179
        */
        //end;


        //Unsupported feature: Code Modification on ""FillIndivTHYPrämie"(PROCEDURE 35)".

        //procedure "FillIndivTHYPrämie"();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivTHYPrämie

        {XXX
        GrTimeEntry.RESET;
        GrTimeEntry.SETRANGE(GrTimeEntry.Tagesdatum,GdFrDat,GdToDat);
        GrTimeEntry.SETRANGE(GrTimeEntry."Zeitkontennr.",'640');
        IF GrTimeEntry.FIND('-') THEN BEGIN
          REPEAT
            GrTimeEntry.DELETEALL;
          UNTIL GrTimeEntry.NEXT = 0;
        END;

        LdFrDat := GdFrDat;
        #14..304
        UNTIL LdDate > LdToDat;
        MESSAGE(TgText035);
        }
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrTimeEntry.DELETEALL;
        #11..307
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivFINKDatevLohn(PROCEDURE 38)".

        //procedure FillIndivFINKDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivFINKDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;

        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);

        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 = true then begin
                        LbFirst1 := false;
                        LtRec := '147605;2;';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';';
                        LxFilesendDat1.Write(LtRec);
                      end;

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      LtRec := LtRec + LcOutput +  ';';
                      LtRec := LtRec + GrEmployee."Department No." + ';';

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        #20..28
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 = true then begin
                          LbFirst1 := false;
                          LtRec := '147605;2;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat1.Write(LtRec);
                        end;

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        LtRec := LtRec + LcOutput +  ';';
                        LtRec := LtRec + GrEmployee."Department No." + ';';

                        LxFilesendDat1.Write(LtRec);

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #98..106
          if GrRemarkLine.FindLast then begin
        #108..153
        #155..160
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivGMWDatevLohn(PROCEDURE 55)".

        //procedure FillIndivGMWDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivGMWDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=89343';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=670';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                        LbFirst2 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat2.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat2.Write(LtDest);
                        LtConsultant := 'BeraterNr=89343';
                        LxFilesendDat2.Write(LtConsultant);
                        LtCompany := 'MandantenNr=672';
                        LxFilesendDat2.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat2.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat2.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat2.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat2.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtCar + LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      if GrEmployee."Pay Group No." = '1' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                      if GrEmployee."Pay Group No." = '2' then begin
                        LxFilesendDat2.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        #28..36
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=89343';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=670';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                          LbFirst2 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat2.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat2.Write(LtDest);
                          LtConsultant := 'BeraterNr=89343';
                          LxFilesendDat2.Write(LtConsultant);
                          LtCompany := 'MandantenNr=672';
                          LxFilesendDat2.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat2.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat2.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat2.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat2.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtCar + LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        if GrEmployee."Pay Group No." = '1' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Pay Group No." = '2' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;
        #148..150
                until GrPeriodEntry.Next = 0;
              end;
        #153..161
          if GrRemarkLine.FindLast then begin
        #163..212
        #214..219
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivMBBuchungsdaten(PROCEDURE 39)".

        //procedure FillIndivMBBuchungsdaten();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivMBBuchungsdaten

        if GrSetup."CC/Clocking Interf. Dest. Path" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        if not GbTestintegration then begin
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
        end else begin
          GiProc := 999999;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetFilter(GrEmployee."Company No.",'<>%1','');
        GlobalFilter;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            LdDate := GdFrDat;
            repeat
              LcDepartment := GrEmployee."Department No.";
              GrTimePlan.Reset;
              GrTimePlan.SetRange(GrTimePlan."Employee No.",GrEmployee."No.");
              GrTimePlan.SetRange(GrTimePlan."Current Date",LdDate);
              if GrTimePlan.Find('-') then begin
                if GrTimePlan."Department No." <> '' then begin
                  LcDepartment := GrTimePlan."Department No.";
                end;
              end;
              LbFirst := true;
              LzComeClock := 0T;
              LcComeRef := '';
              LzLeaveClock := 0T;
              LcLeaveRef := '';
              GrTimeClock.Reset;
              GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
              GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
              if GrTimeClock.Find('-') then begin
                repeat
                  if (GrTimeClock."Coming Clocking Actual" <> 0T) and
                     (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                    if LbFirst then  begin
                      LbFirst := false;
                      LzComeClock := GrTimeClock."Coming Clocking Actual";
                      LcComeRef := GrTimeClock."Coming Ref. Actual";
                    end;
                  end;
                  if (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                     (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                    LzLeaveClock := GrTimeClock."Leaving Clocking Actual";
                    LcLeaveRef := GrTimeClock."Leaving Ref. Actual";
                  end;
                until GrTimeClock.Next = 0;
              end;
              if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                if GrTimeClock.Find('-') then begin
                  repeat
                    if (GrTimeClock."Department Clocking Actual" <> 0T) and
                       (GrTimeClock."Department Entry" <> '') then begin
                      if GuStdServices.TvTimeDiff(GrTimeClock."Department Clocking Actual",
                         GrTimeClock."Department Ref. Actual",LzLeaveClock,LcLeaveRef) > 0 then begin
                        LcDepartment := GrTimeClock."Department Entry";
                      end;
                    end;
                  until GrTimeClock.Next = 0;
                end;
              end;
              GrTimeClock.Reset;
              GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
              GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
              if GrTimeClock.Find('-') then begin
                repeat
                  LbBreak := true;
                  LbLoop := false;
                  if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                    LbLoop := true;
                  end;
                  if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                    LbLoop := true;
                  end;
                  if not LbLoop then begin
                    if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                       (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                       (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                      if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                         GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin

                        GrTimeClock1.Reset;
                        GrTimeClock1.SetRange(GrTimeClock1."Employee No.",GrEmployee."No.");
                        GrTimeClock1.SetRange(GrTimeClock1."Current Date",LdDate);
                        if GrTimeClock1.Find('-') then begin
                          repeat
                            if (GrTimeClock1."Department Clocking Actual" <> 0T) and
                               (GrTimeClock1."Department Entry" <> '') then begin
                              if GuStdServices.TvTimeDiff(
                                 GrTimeClock1."Department Clocking Actual",GrTimeClock1."Department Ref. Actual",
                                 GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                                LcDepartment := GrTimeClock1."Department Entry";
                              end;
                            end;
                          until GrTimeClock1.Next = 0;
                        end;
                        LtRec := LcDepartment;
                        LtRec := LtRec + ';';
                        LtField := GrEmployee."No.";
                        while StrLen(LtField) < 6 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + ';0000;';
                        LiDay := Date2DMY(GrTimeClock."Current Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '.';
                        LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '.';
                        LiYear := Date2DMY(GrTimeClock."Current Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + ';';
                        LtField := '';
                        LtField1 := CopyStr(Format(GrTimeClock."Coming Clocking Actual"),1,2);
                        for LiI := 1 to StrLen(LtField1) do begin
                          if CopyStr(LtField1,LiI,1) = ' ' then begin
                            LtField := LtField + '0';
                          end else begin
                            LtField := LtField + CopyStr(LtField1,LiI,1);
                          end;
                        end;
                        LtRec := LtRec + LtField;
                        LtField := '';
                        LtField1 := CopyStr(Format(GrTimeClock."Coming Clocking Actual"),4,2);
                        for LiI := 1 to StrLen(LtField1) do begin
                          if CopyStr(LtField1,LiI,1) = ' ' then begin
                            LtField := LtField + '0';
                          end else begin
                            LtField := LtField + CopyStr(LtField1,LiI,1);
                          end;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '00;1;';
                        LxFilesendDat.Write(LtRec);

                        if LbBreak then begin
                          LbBreak := false;
                          LbFirst := true;
                          GrTimeClock1.Reset;
                          GrTimeClock1.SetRange(GrTimeClock1."Employee No.",GrEmployee."No.");
                          GrTimeClock1.SetRange(GrTimeClock1."Current Date",GrTimeClock."Current Date");
                          if GrTimeClock1.Find('-') then begin
                            repeat
                              if (GrTimeClock1."Break Clocking Actual" <> 0T) and
                                 (GrTimeClock1."Break Source" <> GrTimeClock1."Break Source"::"Deleted Clocking") then begin
                                LtRec := LcDepartment;
                                LtRec := LtRec + ';';
                                LtField := GrEmployee."No.";
                                while StrLen(LtField) < 6 do begin
                                  LtField := '0' + LtField;
                                end;
                                LtRec := LtRec + LtField;
                                LtRec := LtRec + ';0000;';
                                LiDay := Date2DMY(GrTimeClock1."Current Date",1);
                                LtField := Format(LiDay);
                                while StrLen(LtField) < 2 do begin
                                  LtField := '0' + LtField;
                                end;
                                LtRec := LtRec + LtField;
                                LtRec := LtRec + '.';
                                LiMonth := Date2DMY(GrTimeClock1."Current Date",2);
                                LtField := Format(LiMonth);
                                while StrLen(LtField) < 2 do begin
                                  LtField := '0' + LtField;
                                end;
                                LtRec := LtRec + LtField;
                                LtRec := LtRec + '.';
                                LiYear := Date2DMY(GrTimeClock1."Current Date",3);
                                LtField := Format(LiYear);
                                while StrLen(LtField) < 2 do begin
                                  LtField := '0' + LtField;
                                end;
                                LtRec := LtRec + LtField;
                                LtRec := LtRec + ';';
                                LtField := '';
                                LtField1 := CopyStr(Format(GrTimeClock1."Break Clocking Actual"),1,2);
                                for LiI := 1 to StrLen(LtField1) do begin
                                  if CopyStr(LtField1,LiI,1) = ' ' then begin
                                    LtField := LtField + '0';
                                  end else begin
                                    LtField := LtField + CopyStr(LtField1,LiI,1);
                                  end;
                                end;
                                LtRec := LtRec + LtField;
                                LtField := '';
                                LtField1 := CopyStr(Format(GrTimeClock1."Break Clocking Actual"),4,2);
                                for LiI := 1 to StrLen(LtField1) do begin
                                  if CopyStr(LtField1,LiI,1) = ' ' then begin
                                    LtField := LtField + '0';
                                  end else begin
                                    LtField := LtField + CopyStr(LtField1,LiI,1);
                                  end;
                                end;
                                LtRec := LtRec + LtField;
                                if LbFirst then begin
                                  LbFirst := false;
                                  LtRec := LtRec + '00;2;';
                                end else begin
                                  LbFirst := true;
                                  LtRec := LtRec + '00;1;';
                                end;
                                LxFilesendDat.Write(LtRec);
                              end;
                            until GrTimeClock1.Next = 0;
                          end;
                        end;

                        LtRec := LcDepartment;
                        LtRec := LtRec + ';';
                        LtField := GrEmployee."No.";
                        while StrLen(LtField) < 6 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + ';0000;';
                        LiDay := Date2DMY(GrTimeClock."Current Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '.';
                        LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '.';
                        LiYear := Date2DMY(GrTimeClock."Current Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + ';';
                        LtField := '';
                        LtField1 := CopyStr(Format(GrTimeClock."Leaving Clocking Actual"),1,2);
                        for LiI := 1 to StrLen(LtField1) do begin
                          if CopyStr(LtField1,LiI,1) = ' ' then begin
                            LtField := LtField + '0';
                          end else begin
                            LtField := LtField + CopyStr(LtField1,LiI,1);
                          end;
                        end;
                        LtRec := LtRec + LtField;
                        LtField := '';
                        LtField1 := CopyStr(Format(GrTimeClock."Leaving Clocking Actual"),4,2);
                        for LiI := 1 to StrLen(LtField1) do begin
                          if CopyStr(LtField1,LiI,1) = ' ' then begin
                            LtField := LtField + '0';
                          end else begin
                            LtField := LtField + CopyStr(LtField1,LiI,1);
                          end;
                        end;
                        LtRec := LtRec + LtField;
                        LtRec := LtRec + '00;2;';
                        LxFilesendDat.Write(LtRec);

                      end;
                    end;
                  end;
                until GrTimeClock.Next = 0;
              end;
              LdDate := LdDate + 1;
            until LdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField023;
          GrRemarkLine."Function Description" := TgField024;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProc;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Clocking Interf. Dest. Path");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText020);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..17
          if GrRemarkLine.FindLast then begin
        #19..27
        #29..33
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              LdDate := GdFrDat;
              repeat
                LcDepartment := GrEmployee."Department No.";
                GrTimePlan.Reset;
                GrTimePlan.SetRange(GrTimePlan."Employee No.",GrEmployee."No.");
                GrTimePlan.SetRange(GrTimePlan."Current Date",LdDate);
                if GrTimePlan.Find('-') then begin
                  if GrTimePlan."Department No." <> '' then begin
                    LcDepartment := GrTimePlan."Department No.";
                  end;
                end;
                LbFirst := true;
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
        #73..77
                    if (GrTimeClock."Coming Clocking Actual" <> 0T) and
                       (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                      if LbFirst then  begin
                        LbFirst := false;
                        LzComeClock := GrTimeClock."Coming Clocking Actual";
                        LcComeRef := GrTimeClock."Coming Ref. Actual";
                      end;
                    end;
                    if (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                       (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                      LzLeaveClock := GrTimeClock."Leaving Clocking Actual";
                      LcLeaveRef := GrTimeClock."Leaving Ref. Actual";
        #84..86
                if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                  GrTimeClock.Reset;
                  GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                  GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                  if GrTimeClock.Find('-') then begin
                    repeat
                      if (GrTimeClock."Department Clocking Actual" <> 0T) and
                         (GrTimeClock."Department Entry" <> '') then begin
                        if GuStdServices.TvTimeDiff(GrTimeClock."Department Clocking Actual",
                           GrTimeClock."Department Ref. Actual",LzLeaveClock,LcLeaveRef) > 0 then begin
                          LcDepartment := GrTimeClock."Department Entry";
                        end;
                      end;
                    until GrTimeClock.Next = 0;
                  end;
                end;
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date",LdDate);
                if GrTimeClock.Find('-') then begin
                  repeat
                    LbBreak := true;
                    LbLoop := false;
                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < GrTimeClock."Current Date") then begin
                      LbLoop := true;
                    end;
                    if not LbLoop then begin
                      if (GrTimeClock."Coming Clocking Actual" <> 0T) and (GrTimeClock."Leaving Clocking Actual" <> 0T) and
                         (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") and
                         (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                        if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Actual",GrTimeClock."Coming Ref. Actual",
                           GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin

                          GrTimeClock1.Reset;
                          GrTimeClock1.SetRange(GrTimeClock1."Employee No.",GrEmployee."No.");
                          GrTimeClock1.SetRange(GrTimeClock1."Current Date",LdDate);
                          if GrTimeClock1.Find('-') then begin
                            repeat
                              if (GrTimeClock1."Department Clocking Actual" <> 0T) and
                                 (GrTimeClock1."Department Entry" <> '') then begin
                                if GuStdServices.TvTimeDiff(
                                   GrTimeClock1."Department Clocking Actual",GrTimeClock1."Department Ref. Actual",
                                   GrTimeClock."Leaving Clocking Actual",GrTimeClock."Leaving Ref. Actual") > 0 then begin
                                  LcDepartment := GrTimeClock1."Department Entry";
                                end;
        #242..244
                          LtRec := LcDepartment;
                          LtRec := LtRec + ';';
                          LtField := GrEmployee."No.";
                          while StrLen(LtField) < 6 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + ';0000;';
                          LiDay := Date2DMY(GrTimeClock."Current Date",1);
                          LtField := Format(LiDay);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '.';
                          LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '.';
                          LiYear := Date2DMY(GrTimeClock."Current Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + ';';
                          LtField := '';
                          LtField1 := CopyStr(Format(GrTimeClock."Coming Clocking Actual"),1,2);
                          for LiI := 1 to StrLen(LtField1) do begin
                            if CopyStr(LtField1,LiI,1) = ' ' then begin
                              LtField := LtField + '0';
                            end else begin
                              LtField := LtField + CopyStr(LtField1,LiI,1);
                            end;
                          end;
                          LtRec := LtRec + LtField;
                          LtField := '';
                          LtField1 := CopyStr(Format(GrTimeClock."Coming Clocking Actual"),4,2);
                          for LiI := 1 to StrLen(LtField1) do begin
                            if CopyStr(LtField1,LiI,1) = ' ' then begin
                              LtField := LtField + '0';
                            end else begin
                              LtField := LtField + CopyStr(LtField1,LiI,1);
                            end;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '00;1;';
                          LxFilesendDat.Write(LtRec);

                          if LbBreak then begin
                            LbBreak := false;
                            LbFirst := true;
                            GrTimeClock1.Reset;
                            GrTimeClock1.SetRange(GrTimeClock1."Employee No.",GrEmployee."No.");
                            GrTimeClock1.SetRange(GrTimeClock1."Current Date",GrTimeClock."Current Date");
                            if GrTimeClock1.Find('-') then begin
                              repeat
                                if (GrTimeClock1."Break Clocking Actual" <> 0T) and
                                   (GrTimeClock1."Break Source" <> GrTimeClock1."Break Source"::"Deleted Clocking") then begin
                                  LtRec := LcDepartment;
                                  LtRec := LtRec + ';';
                                  LtField := GrEmployee."No.";
                                  while StrLen(LtField) < 6 do begin
                                    LtField := '0' + LtField;
                                  end;
                                  LtRec := LtRec + LtField;
                                  LtRec := LtRec + ';0000;';
                                  LiDay := Date2DMY(GrTimeClock1."Current Date",1);
                                  LtField := Format(LiDay);
                                  while StrLen(LtField) < 2 do begin
                                    LtField := '0' + LtField;
                                  end;
                                  LtRec := LtRec + LtField;
                                  LtRec := LtRec + '.';
                                  LiMonth := Date2DMY(GrTimeClock1."Current Date",2);
                                  LtField := Format(LiMonth);
                                  while StrLen(LtField) < 2 do begin
                                    LtField := '0' + LtField;
                                  end;
                                  LtRec := LtRec + LtField;
                                  LtRec := LtRec + '.';
                                  LiYear := Date2DMY(GrTimeClock1."Current Date",3);
                                  LtField := Format(LiYear);
                                  while StrLen(LtField) < 2 do begin
                                    LtField := '0' + LtField;
                                  end;
                                  LtRec := LtRec + LtField;
                                  LtRec := LtRec + ';';
                                  LtField := '';
                                  LtField1 := CopyStr(Format(GrTimeClock1."Break Clocking Actual"),1,2);
                                  for LiI := 1 to StrLen(LtField1) do begin
                                    if CopyStr(LtField1,LiI,1) = ' ' then begin
                                      LtField := LtField + '0';
                                    end else begin
                                      LtField := LtField + CopyStr(LtField1,LiI,1);
                                    end;
                                  end;
                                  LtRec := LtRec + LtField;
                                  LtField := '';
                                  LtField1 := CopyStr(Format(GrTimeClock1."Break Clocking Actual"),4,2);
                                  for LiI := 1 to StrLen(LtField1) do begin
                                    if CopyStr(LtField1,LiI,1) = ' ' then begin
                                      LtField := LtField + '0';
                                    end else begin
                                      LtField := LtField + CopyStr(LtField1,LiI,1);
                                    end;
                                  end;
                                  LtRec := LtRec + LtField;
                                  if LbFirst then begin
                                    LbFirst := false;
                                    LtRec := LtRec + '00;2;';
                                  end else begin
                                    LbFirst := true;
                                    LtRec := LtRec + '00;1;';
                                  end;
                                  LxFilesendDat.Write(LtRec);
                                end;
                              until GrTimeClock1.Next = 0;
                            end;
                          end;

                          LtRec := LcDepartment;
                          LtRec := LtRec + ';';
                          LtField := GrEmployee."No.";
                          while StrLen(LtField) < 6 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + ';0000;';
                          LiDay := Date2DMY(GrTimeClock."Current Date",1);
                          LtField := Format(LiDay);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '.';
                          LiMonth := Date2DMY(GrTimeClock."Current Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '.';
                          LiYear := Date2DMY(GrTimeClock."Current Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + ';';
                          LtField := '';
                          LtField1 := CopyStr(Format(GrTimeClock."Leaving Clocking Actual"),1,2);
                          for LiI := 1 to StrLen(LtField1) do begin
                            if CopyStr(LtField1,LiI,1) = ' ' then begin
                              LtField := LtField + '0';
                            end else begin
                              LtField := LtField + CopyStr(LtField1,LiI,1);
                            end;
                          end;
                          LtRec := LtRec + LtField;
                          LtField := '';
                          LtField1 := CopyStr(Format(GrTimeClock."Leaving Clocking Actual"),4,2);
                          for LiI := 1 to StrLen(LtField1) do begin
                            if CopyStr(LtField1,LiI,1) = ' ' then begin
                              LtField := LtField + '0';
                            end else begin
                              LtField := LtField + CopyStr(LtField1,LiI,1);
                            end;
                          end;
                          LtRec := LtRec + LtField;
                          LtRec := LtRec + '00;2;';
                          LxFilesendDat.Write(LtRec);

                        end;
        #83..86
                LdDate := LdDate + 1;
              until LdDate > GdToDat;
            end;
        #306..351
        #353..358
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivMBDatevLohn(PROCEDURE 40)".

        //procedure FillIndivMBDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivMBDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=200171';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=003';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                        LbFirst2 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat2.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat2.Write(LtDest);
                        LtConsultant := 'BeraterNr=200171';
                        LxFilesendDat2.Write(LtConsultant);
                        LtCompany := 'MandantenNr=002';
                        LxFilesendDat2.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat2.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat2.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat2.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat2.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtCar + LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Department No." + ';';

                      if GrEmployee."Pay Group No." = '1' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                      if GrEmployee."Pay Group No." = '2' then begin
                        LxFilesendDat2.Write(LtRec);
                      end;

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;
        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        #28..36
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=200171';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=003';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                          LbFirst2 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat2.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat2.Write(LtDest);
                          LtConsultant := 'BeraterNr=200171';
                          LxFilesendDat2.Write(LtConsultant);
                          LtCompany := 'MandantenNr=002';
                          LxFilesendDat2.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat2.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat2.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat2.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat2.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtCar + LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Department No." + ';';

                        if GrEmployee."Pay Group No." = '1' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Pay Group No." = '2' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #156..164
          if GrRemarkLine.FindLast then begin
        #166..214
        #216..221
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivHADRSPLohn(PROCEDURE 41)".

        //procedure FillIndivHADRSPLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHADRSPLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if GrEmployee."Pay Group No." = '100' then begin
                        LtCompany := '100' + ';';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField + ';';
                        end;
                        LtRec := LtField;
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField + ';';
                        end;

                        LtRec := LtCompany + LtRec + LtField + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                        LiDay := Date2DMY(GrPeriodEntry."Entry Date",1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField + ';';
                        end;

                        LtRec := LtRec + LtField + ';' + ';' + ';' + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + LcOutput + ';' + ';';

                        if GrEmployee."Pay Group No." = '100' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField033;
          GrRemarkLine."Function Description" := TgField034;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if GrEmployee."Pay Group No." = '100' then begin
                          LtCompany := '100' + ';';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField + ';';
                          end;
                          LtRec := LtField;
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField + ';';
                          end;

                          LtRec := LtCompany + LtRec + LtField + ';';
                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                            LtRec := LtRec + GrEmployee."No." + ';';
                          end;
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                          LiDay := Date2DMY(GrPeriodEntry."Entry Date",1);
                          LtField := Format(LiDay);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField + ';';
                          end;

                          LtRec := LtRec + LtField + ';' + ';' + ';' + ';';

                          PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                          if PnDecimal <> 0 then begin
                            LnI := Round(PnDecimal,1);
                            if LnI = PnDecimal then begin
                              LtDec := Format(PnDecimal,7,0) + ',00';
                            end else begin
                              LnI := Round(PnDecimal*10,1);
                              if LnI = PnDecimal*10 then begin
                                LtDec := Format(PnDecimal,9,0) + '0';
                              end else begin
                                LtDec := Format(PnDecimal,10,0);
                              end;
                            end;
                          end;
                          LcOutput := '';

                          for LiI := 1 to 10 do begin
                            LtByte := CopyStr(LtDec,LiI,1);
                            if LtByte <> '' then begin
                              LcOutput := Format(LcOutput + LtByte);
                            end;
                          end;

                          LtRec := LtRec + LcOutput + ';' + ';';

                          if GrEmployee."Pay Group No." = '100' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
        #97..100
                until GrPeriodEntry.Next = 0;
              end;
        #103..111
          if GrRemarkLine.FindLast then begin
        #113..158
        #160..165
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivFVMSPLohn(PROCEDURE 52)".

        //procedure FillIndivFVMSPLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FÜLLENINDIVFVMSPLOHN

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := '6345;';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      LtRec := LtRec + GrEmployee."No." + ';';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;;;';
                      LtRec := LtRec + LcOutput + ';;';

                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField033;
          GrRemarkLine."Function Description" := TgField034;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..21
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := '6345;';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + GrEmployee."No." + ';';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;;;';
                        LtRec := LtRec + LcOutput + ';;';

                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #81..89
          if GrRemarkLine.FindLast then begin
        #91..129
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivLSFSinf(PROCEDURE 59)".



        //Unsupported feature: Code Modification on "FillIndivLSFSinf(PROCEDURE 59)".

        //procedure FillIndivLSFSinf();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivLSFSinf

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := GrEmployee."No." + '|';
                      LtRec := LtRec + DatePreZero(GrPeriodEntry."From Period Date",'-',false,true) + '|';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + '|';

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput;

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField037;
          GrRemarkLine."Function Description" := TgField038;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := GrEmployee."No." + '|';
                        LtRec := LtRec + DatePreZero(GrPeriodEntry."From Period Date",'-',false,true) + '|';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + '|';

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput;

                        LxFilesendDat1.Write(LtRec);

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #71..79
          if GrRemarkLine.FindLast then begin
        #81..126
        #128..133
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivLSFSinfFehl(PROCEDURE 58)".



        //Unsupported feature: Code Modification on "FillIndivLSFSinfFehl(PROCEDURE 58)".

        //procedure FillIndivLSFSinfFehl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivLSFSinfFehl

        if GrSetup."CC/Payroll Dest. Path/Cau.Abs." <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivLSFSinfFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivLSFSinfFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivLSFSinfFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivLSFSinfFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLSFSinfFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLSFSinfFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivLSFSinfFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivLSFSinfFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivLSFSinfFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Cau.Abs.");
        LxFilesendDat1.Close;

        Commit;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        #20..28
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivLSFSinfFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivLSFSinfFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #49..61
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLSFSinfFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #48..50
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLSFSinfFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #78..81
        #62..67
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivLSFSinfFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #108..112
        #114..122
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then
                GoRegion := GrEmployee."State No.";
              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #91..93
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivLSFSinfFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #153..155
                  end;
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #169..178
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivLAPDatevLohn(PROCEDURE 1113500001)".

        //procedure FillIndivLAPDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivLAPDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 then begin
                        LbFirst1 := false;
                        LtRec := '163816;10493;';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField;
                        LxFilesendDat1.Write(LtRec);
                      end;

                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := GrEmployee."Employee No. - Payroll" + ';;;';
                      end else begin
                        if Evaluate(LiI,GrEmployee."No.") then begin
                          LtRec := Format(LiI) + ';;;';
                        end else begin
                          LtRec := GrEmployee."No." + ';;;';
                        end;
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;';

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,0);
                          end;
                        end;
                      end;

                      LtRec := LtRec + LtDec + ';;;;';
                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;

            LcTimeAcc1 := '';
            LcTimeAcc2 := '';
            LcTimeAccAbs := '';
            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                     (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                    LbFlag := true;
                    if GcFilterTAGroup <> '' then begin
                      LbFlag := false;
                      GrTAGrLine.Reset;
                      GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                      if GrTAGrLine.Find('-') then begin
                        repeat
                          if GrTAGrLine."Time Account No." <> '' then begin
                            if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                              LbFlag := true;
                            end;
                          end;
                        until (LbFlag = true) or (GrTAGrLine.Next = 0);
                      end;
                    end;
                    if LbFlag then begin
                      LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
                      LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
                      LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                      if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                        LcTimeAccHr := GrTimeAcc."Datev/AK";
                      end else begin
                        LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                      end;

                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        if Evaluate(LiI,GrEmployee."No.") then begin
                          LtRec := Format(LiI) + ';';
                        end else begin
                          LtRec := GrEmployee."No." + ';';
                        end;
                      end;

                      LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                      if GrEmployee."Division No." = '2' then begin
                        LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                      end else begin
                        LcPayTypeIndiv := '';
                      end;
                      LtRec := LtRec + LcPayTypeIndiv + ';';

                      LnDecimal := 0;
                      GrTimeEntry.Reset;
                      GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                      GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                      GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
                      if GrTimeEntry.Find('-') then begin
                        repeat
                          LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                        until GrTimeEntry.Next = 0;
                      end;
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,0);
                          end;
                        end;

                        LtRec := LtRec + LtDec + ';';

                        LnDecimal := 0;
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                        if GrTimeEntry.Find('-') then begin
                          repeat
                            LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                          until GrTimeEntry.Next = 0;
                        end;
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,0);
                            end;
                          end;
                        end;
                        LtRec := LtRec + LtDec + ';;;;;';
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                end else begin
                  if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                      LbFlag := true;
                      if GcFilterTAGroup <> '' then begin
                        LbFlag := false;
                        GrTAGrLine.Reset;
                        GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                        if GrTAGrLine.Find('-') then begin
                          repeat
                            if GrTAGrLine."Time Account No." <> '' then begin
                              if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                LbFlag := true;
                              end;
                            end;
                          until (LbFlag = true) or (GrTAGrLine.Next = 0);
                        end;
                      end;
                      if LbFlag then begin
                        LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
                        LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                        if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                          LcTimeAccHr := GrTimeAcc."Datev/AK";
                        end else begin
                          LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          if Evaluate(LiI,GrEmployee."No.") then begin
                            LtRec := Format(LiI) + ';';
                          end else begin
                            LtRec := GrEmployee."No." + ';';
                          end;
                        end;

                        LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                        if GrEmployee."Division No." = '2' then begin
                          LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                        end else begin
                          LcPayTypeIndiv := '';
                        end;
                        LtRec := LtRec + LcPayTypeIndiv + ';';

                        LnDecimal := 0;
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
                        if GrTimeEntry.Find('-') then begin
                          repeat
                            LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                          until GrTimeEntry.Next = 0;
                        end;
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,0);
                            end;
                          end;

                          LtRec := LtRec + LtDec + ';';

                          LnDecimal := 0;
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                          if GrTimeEntry.Find('-') then begin
                            repeat
                              LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                            until GrTimeEntry.Next = 0;
                          end;
                          if LnDecimal <> 0 then begin
                            LnI := Round(LnDecimal,1);
                            if LnI = LnDecimal then begin
                              LtDec := Format(LnDecimal) + ',00';
                            end else begin
                              LnI := Round(LnDecimal*10,1);
                              if LnI = LnDecimal*10 then begin
                                LtDec := Format(LnDecimal,0) + '0';
                              end else begin
                                LtDec := Format(LnDecimal,0);
                              end;
                            end;
                          end;
                          LtRec := LtRec + LtDec + ';;;;;';
                          LxFilesendDat1.Write(LtRec);
                        end;
                      end;
                    end;
                  end;
                  if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") = true) and
                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                      LbFlag := true;
                      if GcFilterTAGroup <> '' then begin
                        LbFlag := false;
                        GrTAGrLine.Reset;
                        GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                        if GrTAGrLine.Find('-') then begin
                          repeat
                            if GrTAGrLine."Time Account No." <> '' then begin
                              if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                LbFlag := true;
                              end;
                            end;
                          until (LbFlag = true) or (GrTAGrLine.Next = 0);
                        end;
                      end;
                      if LbFlag then begin
                        LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
                        LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                        if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                          LcTimeAccHr := GrTimeAcc."Datev/AK";
                        end else begin
                          LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          if Evaluate(LiI,GrEmployee."No.") then begin
                            LtRec := Format(LiI) + ';';
                          end else begin
                            LtRec := GrEmployee."No." + ';';
                          end;
                        end;

                        LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                        if GrEmployee."Division No." = '2' then begin
                          LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                        end else begin
                          LcPayTypeIndiv := '';
                        end;
                        LtRec := LtRec + LcPayTypeIndiv +';';

                        LnDecimal := 0;
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
                        if GrTimeEntry.Find('-') then begin
                          repeat
                            LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                          until GrTimeEntry.Next = 0;
                        end;
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,0);
                            end;
                          end;
                          LtRec := LtRec + LtDec + ';';

                          LnDecimal := 0;
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                          if GrTimeEntry.Find('-') then begin
                            repeat
                              LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                            until GrTimeEntry.Next = 0;
                          end;
                          if LnDecimal <> 0 then begin
                            LnI := Round(LnDecimal,1);
                            if LnI = LnDecimal then begin
                              LtDec := Format(LnDecimal) + ',00';
                            end else begin
                              LnI := Round(LnDecimal*10,1);
                              if LnI = LnDecimal*10 then begin
                                LtDec := Format(LnDecimal,0) + '0';
                              end else begin
                                LtDec := Format(LnDecimal,0);
                              end;
                            end;
                          end;
                          LtRec := LtRec + LtDec + ';;;;;';
                          LxFilesendDat1.Write(LtRec);
                        end;
                      end;
                    end;
                  end;
                end;
              end;

              if not GrEmployee."Absent Integration Inactive" then begin
                GoRegion := GrSetup."GE/State No.";
                if GrEmployee."State No." > 0 then
                  GoRegion := GrEmployee."State No.";
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
                          end;
                        end;
                      end;
                      if LbFlag then begin
                        LcTimeAcc1 := GrCalendar."TA No. Public Holiday";
                        LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                        if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                          LcTimeAccHr := GrTimeAcc."Datev/AK";
                        end else begin
                          LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                        end;

                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          if Evaluate(LiI,GrEmployee."No.") then begin
                            LtRec := Format(LiI) + ';';
                          end else begin
                            LtRec := GrEmployee."No." + ';';
                          end;
                        end;

                        LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                        if GrEmployee."Division No." = '2' then begin
                          LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                        end else begin
                          LcPayTypeIndiv := '';
                        end;

                        LtRec := LtRec + LcPayTypeIndiv +';';

                        LnDecimal := 0;
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
                        if GrTimeEntry.Find('-') then begin
                          repeat
                            LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                          until GrTimeEntry.Next = 0;
                        end;
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,0);
                            end;
                          end;
                          LtRec := LtRec + LtDec + ';';

                          LnDecimal := 0;
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                          if GrTimeEntry.Find('-') then begin
                            repeat
                              LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                            until GrTimeEntry.Next = 0;
                          end;
                          if LnDecimal <> 0 then begin
                            LnI := Round(LnDecimal,1);
                            if LnI = LnDecimal then begin
                              LtDec := Format(LnDecimal) + ',00';
                            end else begin
                              LnI := Round(LnDecimal*10,1);
                              if LnI = LnDecimal*10 then begin
                                LtDec := Format(LnDecimal,0) + '0';
                              end else begin
                                LtDec := Format(LnDecimal,0);
                              end;
                            end;
                          end;
                          LtRec := LtRec + LtDec + ';;;;;';
                          LxFilesendDat1.Write(LtRec);
                        end;
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;

          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField017;
          GrRemarkLine."Function Description" := TgField018;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 then begin
                          LbFirst1 := false;
                          LtRec := '163816;10493;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField;
                          LxFilesendDat1.Write(LtRec);
        #226..228
                          LtRec := GrEmployee."Employee No. - Payroll" + ';;;';
                        end else begin
                          if Evaluate(LiI,GrEmployee."No.") then begin
                            LtRec := Format(LiI) + ';;;';
                          end else begin
                            LtRec := GrEmployee."No." + ';;;';
                          end;
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;';

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
        #182..194

                        LtRec := LtRec + LtDec + ';;;;';
                        LxFilesendDat1.Write(LtRec);

        #197..199
                until GrPeriodEntry.Next = 0;
              end;

              LcTimeAcc1 := '';
              LcTimeAcc2 := '';
              LcTimeAccAbs := '';
              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
        #202..220
        #320..344
        #245..299
                  end else begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                         (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                        LbFlag := true;
                        if GcFilterTAGroup <> '' then begin
                          LbFlag := false;
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                  LbFlag := true;
                                end;
                              end;
                            until (LbFlag = true) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                        if LbFlag then begin
                          LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
                          LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                          if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                            LcTimeAccHr := GrTimeAcc."Datev/AK";
                          end else begin
                            LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                          end;

                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                            if Evaluate(LiI,GrEmployee."No.") then begin
                              LtRec := Format(LiI) + ';';
                            end else begin
                              LtRec := GrEmployee."No." + ';';
                            end;
                          end;

                          LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                          if GrEmployee."Division No." = '2' then begin
                            LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                          end else begin
                            LcPayTypeIndiv := '';
                          end;
                          LtRec := LtRec + LcPayTypeIndiv + ';';
        #370..374
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
        #376..392

                            LtRec := LtRec + LtDec + ';';

                            LnDecimal := 0;
                            GrTimeEntry.Reset;
                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                            GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                            if GrTimeEntry.Find('-') then begin
                              repeat
                                LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                              until GrTimeEntry.Next = 0;
                            end;
                            if LnDecimal <> 0 then begin
                              LnI := Round(LnDecimal,1);
                              if LnI = LnDecimal then begin
                                LtDec := Format(LnDecimal) + ',00';
                              end else begin
                                LnI := Round(LnDecimal*10,1);
                                if LnI = LnDecimal*10 then begin
                                  LtDec := Format(LnDecimal,0) + '0';
                                end else begin
                                  LtDec := Format(LnDecimal,0);
                                end;
                              end;
                            end;
                            LtRec := LtRec + LtDec + ';;;;;';
                            LxFilesendDat1.Write(LtRec);
        #80..82
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") = true) and
                         (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                        LbFlag := true;
                        if GcFilterTAGroup <> '' then begin
                          LbFlag := false;
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GcFilterTAGroup);
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                  LbFlag := true;
                                end;
                              end;
                            until (LbFlag = true) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                        if LbFlag then begin
                          LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
                          LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                          if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                            LcTimeAccHr := GrTimeAcc."Datev/AK";
                          end else begin
                            LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                          end;

                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                            if Evaluate(LiI,GrEmployee."No.") then begin
                              LtRec := Format(LiI) + ';';
                            end else begin
                              LtRec := GrEmployee."No." + ';';
                            end;
                          end;

                          LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                          if GrEmployee."Division No." = '2' then begin
                            LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                          end else begin
                            LcPayTypeIndiv := '';
                          end;
                          LtRec := LtRec + LcPayTypeIndiv +';';
        #485..489
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
        #491..507
                            LtRec := LtRec + LtDec + ';';

                            LnDecimal := 0;
                            GrTimeEntry.Reset;
                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                            GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                            if GrTimeEntry.Find('-') then begin
                              repeat
                                LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                              until GrTimeEntry.Next = 0;
                            end;
                            if LnDecimal <> 0 then begin
                              LnI := Round(LnDecimal,1);
                              if LnI = LnDecimal then begin
                                LtDec := Format(LnDecimal) + ',00';
                              end else begin
                                LnI := Round(LnDecimal*10,1);
                                if LnI = LnDecimal*10 then begin
                                  LtDec := Format(LnDecimal,0) + '0';
                                end else begin
                                  LtDec := Format(LnDecimal,0);
                                end;
                              end;
                            end;
                            LtRec := LtRec + LtDec + ';;;;;';
                            LxFilesendDat1.Write(LtRec);
        #430..432
        #87..89

                if not GrEmployee."Absent Integration Inactive" then begin
                  GoRegion := GrSetup."GE/State No.";
                  if GrEmployee."State No." > 0 then
                    GoRegion := GrEmployee."State No.";
                  GrCalendar.Reset;
                  GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                  GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                  if GrCalendar.Find('-') then begin
                    if (GrCalendar."TA No. Public Holiday" <> '') and
                       (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        LbFlag := true;
                        if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                          if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                            if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                               (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                              GrTAGrLine.Reset;
                              GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                              if GrTAGrLine.Find('-') then begin
                                repeat
                                  if GrTAGrLine."Time Account No." <> '' then begin
                                    if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                      LbFlag := false;
                                    end;
                                  end;
                                until (LbFlag = false) or (GrTAGrLine.Next = 0);
                              end;
        #429..431
                        if LbFlag then begin
                          LcTimeAcc1 := GrCalendar."TA No. Public Holiday";
                          LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                          if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                            LcTimeAccHr := GrTimeAcc."Datev/AK";
                          end else begin
                            LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                          end;

                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                            if Evaluate(LiI,GrEmployee."No.") then begin
                              LtRec := Format(LiI) + ';';
                            end else begin
                              LtRec := GrEmployee."No." + ';';
                            end;
                          end;

                          LtRec := LtRec + Format(Date2DMY(GdDate,1)) + ';' + LcTimeAccAbs + ';';

                          if GrEmployee."Division No." = '2' then begin
                            LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                          end else begin
                            LcPayTypeIndiv := '';
                          end;

                          LtRec := LtRec + LcPayTypeIndiv +';';

                          LnDecimal := 0;
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAccHr);
                          if GrTimeEntry.Find('-') then begin
                            repeat
                              LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                            until GrTimeEntry.Next = 0;
                          end;
                          if LnDecimal <> 0 then begin
                            LnI := Round(LnDecimal,1);
                            if LnI = LnDecimal then begin
                              LtDec := Format(LnDecimal) + ',00';
                            end else begin
                              LnI := Round(LnDecimal*10,1);
                              if LnI = LnDecimal*10 then begin
                                LtDec := Format(LnDecimal,0) + '0';
                              end else begin
                                LtDec := Format(LnDecimal,0);
                              end;
                            end;
                            LtRec := LtRec + LtDec + ';';

                            LnDecimal := 0;
                            GrTimeEntry.Reset;
                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                            GrTimeEntry.SetRange(GrTimeEntry."Current Date",GdDate);
                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",GrTimeAcc."No.");
                            if GrTimeEntry.Find('-') then begin
                              repeat
                                LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                              until GrTimeEntry.Next = 0;
                            end;
                            if LnDecimal <> 0 then begin
                              LnI := Round(LnDecimal,1);
                              if LnI = LnDecimal then begin
                                LtDec := Format(LnDecimal) + ',00';
                              end else begin
                                LnI := Round(LnDecimal*10,1);
                                if LnI = LnDecimal*10 then begin
                                  LtDec := Format(LnDecimal,0) + '0';
                                end else begin
                                  LtDec := Format(LnDecimal,0);
                                end;
                              end;
                            end;
                            LtRec := LtRec + LtDec + ';;;;;';
                            LxFilesendDat1.Write(LtRec);
                          end;
        #396..400
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #519..526
          if GrRemarkLine.FindLast then begin
        #528..566
          if GrRemarkLine.FindLast then begin
        #568..613
        #615..620
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivHVDFibu(PROCEDURE 19)".



        //Unsupported feature: Code Modification on "FillIndivHVDFibu(PROCEDURE 19)".

        //procedure FillIndivHVDFibu();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHVDFibu

        GwWindowMain.Open(TgField001 + TgField002);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        GuExpServicesPayAbsFDC.HVDFibuInitNAPA(GtDestCompany,GdFrDat);
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      GuExpServicesPayAbsFDC.HVDFibuFillNAPA(GtDestCompany,GrPeriodEntry);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField039;
          GrRemarkLine."Function Description" := TgField040;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #7..16
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        GuExpServicesPayAbsFDC.HVDFibuFillNAPA(GtDestCompany,GrPeriodEntry);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #34..42
          if GrRemarkLine.FindLast then begin
        #44..85
        #87..92
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivLoga(PROCEDURE 66)".



        //Unsupported feature: Code Modification on "FillIndivLoga(PROCEDURE 66)".

        //procedure FillIndivLoga();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivLoga

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LtRec := TgText054;
        LxFilesendDat1.Write(PadStr(LtRec,127));

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := '[VARTAB];;';
                      if GrSetup2."PE/External File Org-Value" <> '' then begin
                        LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      if GrEmployee."Contract No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrEmployee."No." + ';;;;';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                        if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                           (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                          LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                        end else begin
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                            LtRec := LtRec + LcOutput + ';;;;;;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                              LtRec := ';;;' + LtRec + LcOutput + ';;;;;';
                            end else begin
                              LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                      end;

                      LdDate := GrPeriodEntry."From Period Date";
                      if GrSetup2."PE/Enter Period Date + 1" then begin
                        LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                      end;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';TEMPVISION;';

                      LdDate := Today;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                      LxFilesendDat1.Write(PadStr(LtRec,127));

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        GiPayCount := 0;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivLogaFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivLogaFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivLogaFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivLogaFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivLogaFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivLogaFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivLogaFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(PadStr(LtRec,127));
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField041;
          GrRemarkLine."Function Description" := TgField042;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..17
        #19..27
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := '[VARTAB];;';
                        if GrSetup2."PE/External File Org-Value" <> '' then begin
                          LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        if GrEmployee."Contract No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrEmployee."No." + ';;;;';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,10,0);
        #89..91
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                          if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                             (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                            LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                              LtRec := LtRec + LcOutput + ';;;;;;;;';
                            end else begin
                              if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                                LtRec := ';;;' + LtRec + LcOutput + ';;;;;';
                              end else begin
                                LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                              end;
                            end;
                          end;
                        end else begin
                          LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                        end;

                        LdDate := GrPeriodEntry."From Period Date";
                        if GrSetup2."PE/Enter Period Date + 1" then begin
                          LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                        end;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';TEMPVISION;';

                        LdDate := Today;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                        LxFilesendDat1.Write(PadStr(LtRec,127));

        #235..237
                until GrPeriodEntry.Next = 0;
              end;
        #151..159
        #161..170
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivLogaFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivLogaFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #191..203
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #66..68
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #190..192
                    end;
        #204..209
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivLogaFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #250..254
        #256..264
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then
                GoRegion := GrEmployee."State No.";
              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #220..222
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivLogaFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(PadStr(LtRec,127));
        #234..238
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #311..318
          if GrRemarkLine.FindLast then begin
        #320..365
        #367..372
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivANADatevLohn(PROCEDURE 1113500002)".

        //procedure FillIndivANADatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivANADatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 = true then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=98308';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=001';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtCar + LtRec + LtField + ';';
                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" <> '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 = true then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=98308';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=001';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtCar + LtRec + LtField + ';';
                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" <> '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #113..121
          if GrRemarkLine.FindLast then begin
        #123..168
        #170..175
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivUelzenDatevLohn(PROCEDURE 1113500003)".

        //procedure FillIndivUelzenDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivUelzenDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if LbFirst1 = true then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=255852';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=1';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth+1);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtCar + LtRec + LtField + ';';
                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" <> '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if LbFirst1 = true then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=255852';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=1';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth+1);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtCar + LtRec + LtField + ';';
                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" <> '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #113..121
          if GrRemarkLine.FindLast then begin
        #123..168
        #170..175
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivGUTDatevLohn(PROCEDURE 1113500004)".

        //procedure FillIndivGUTDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivGUTDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      if (LbFirst1 = true) then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=30738';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=045';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtCar + LtRec + LtField + ';';
                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Department No." + ';';
                      if GrEmployee."Pay Group No." = '1' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        if (LbFirst1 = true) then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=30738';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=045';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtCar + LtRec + LtField + ';';
                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Department No." + ';';
                        if GrEmployee."Pay Group No." = '1' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
        #110..112
                until GrPeriodEntry.Next = 0;
              end;
        #115..123
          if GrRemarkLine.FindLast then begin
        #125..170
        #172..177
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivIRLEDatevLohn(PROCEDURE 1113500005)".

        //procedure FillIndivIRLEDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivIRLEDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      if GrSetup."PE/Period Values/Pay rounded" then begin
                        LnRounded := Round(GrPeriodEntry."Time Account Value",0.25);
                        if LbFirst1 then begin
                          LbFirst1 := false;
                          LtRec := '22665;13507;';
                          LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                          LtField := Format(LiMonth);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                        end;
                          LtRec := LtRec + LtField + '/';
                          LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                          LtField := Format(LiYear);
                          while StrLen(LtField) < 2 do begin
                            LtField := '0' + LtField;
                          end;
                          LtRec := LtRec + LtField + ';';
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                        LtRec := GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        LtRec := LtRec + Format(LnRounded) + ';';
                        LtRec := LtRec + GrEmployee."Department No." + ';';
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
            until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        if GrSetup."PE/Period Values/Pay rounded" then begin
                          LnRounded := Round(GrPeriodEntry."Time Account Value",0.25);
                          if LbFirst1 then begin
                            LbFirst1 := false;
                            LtRec := '22665;13507;';
                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                            LtField := Format(LiMonth);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                          end;
                            LtRec := LtRec + LtField + '/';
                            LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                            LtField := Format(LiYear);
                            while StrLen(LtField) < 2 do begin
                              LtField := '0' + LtField;
                            end;
                            LtRec := LtRec + LtField + ';';
                            LxFilesendDat1.Write(LtRec);
                          end;
                          if GrEmployee."Employee No. - Payroll" <> '' then begin
                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                          end else begin
                          LtRec := GrEmployee."No." + ';';
                          end;
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                          LtRec := LtRec + Format(LnRounded) + ';';
                          LtRec := LtRec + GrEmployee."Department No." + ';';
                          LxFilesendDat1.Write(LtRec);
                        end;
                      end;
        #69..72
            end;
          until GrEmployee.Next = 0;
        #74..80
          if GrRemarkLine.FindLast then begin
        #82..127
        #129..134
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivWEILINGDatevLohn(PROCEDURE 1113500006)".

        //procedure FillIndivWEILINGDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivWEILINGDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      if (LbFirst1 = true) and (GrEmployee."Company No." = '1') then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=2628';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=865';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;
                      if (LbFirst2 = true) and (GrEmployee."Company No." = '2') then begin
                        LbFirst2 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat2.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat2.Write(LtDest);
                        LtConsultant := 'BeraterNr=2628';
                        LxFilesendDat2.Write(LtConsultant);
                        LtCompany := 'MandantenNr=32872';
                        LxFilesendDat2.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat2.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat2.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat2.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat2.Write(LtMovement);
                      end;
                      LtCar := '3;';
                      LtDay := '01';
                      LbNext := false;
                      LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 4 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtCar + LtRec + LtField + ';';
                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Department No." + ';';
                      if GrEmployee."Company No." = '1' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                      if GrEmployee."Company No." = '2' then begin
                        LxFilesendDat2.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        #28..36
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        if (LbFirst1 = true) and (GrEmployee."Company No." = '1') then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=2628';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=865';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;
                        if (LbFirst2 = true) and (GrEmployee."Company No." = '2') then begin
                          LbFirst2 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat2.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat2.Write(LtDest);
                          LtConsultant := 'BeraterNr=2628';
                          LxFilesendDat2.Write(LtConsultant);
                          LtCompany := 'MandantenNr=32872';
                          LxFilesendDat2.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat2.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat2.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat2.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat2.Write(LtMovement);
                        end;
                        LtCar := '3;';
                        LtDay := '01';
                        LbNext := false;
                        LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 4 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtCar + LtRec + LtField + ';';
                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Department No." + ';';
                        if GrEmployee."Company No." = '1' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Company No." = '2' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;
        #143..145
                until GrPeriodEntry.Next = 0;
              end;
        #148..156
          if GrRemarkLine.FindLast then begin
        #158..207
        #209..214
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivVIETZDatevLohn(PROCEDURE 1140000)".

        //procedure FillIndivVIETZDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivVIETZDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) and (GrEmployee."Pay Group No." = 'H/E') then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=132750';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=101';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      if (LbFirst2 = true) and (GrEmployee."Pay Group No." = 'T/L') then begin
                        LbFirst2 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat2.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat2.Write(LtDest);
                        LtConsultant := 'BeraterNr=111925';
                        LxFilesendDat2.Write(LtConsultant);
                        LtCompany := 'MandantenNr=187';
                        LxFilesendDat2.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat2.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat2.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat2.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat2.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtCar + LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';;';
                      end else begin
                        LtRec := LtRec + ';;';
                      end;
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      if GrEmployee."Pay Group No." = 'H/E' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                      if GrEmployee."Pay Group No." = 'T/L' then begin
                        LxFilesendDat2.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        #28..35
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) and (GrEmployee."Pay Group No." = 'H/E') then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=132750';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=101';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        if (LbFirst2 = true) and (GrEmployee."Pay Group No." = 'T/L') then begin
                          LbFirst2 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat2.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat2.Write(LtDest);
                          LtConsultant := 'BeraterNr=111925';
                          LxFilesendDat2.Write(LtConsultant);
                          LtCompany := 'MandantenNr=187';
                          LxFilesendDat2.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat2.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat2.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat2.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat2.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtCar + LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';;';
                        end else begin
                          LtRec := LtRec + ';;';
                        end;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        if GrEmployee."Pay Group No." = 'H/E' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Pay Group No." = 'T/L' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;
        #146..148
                until GrPeriodEntry.Next = 0;
              end;
        #151..159
          if GrRemarkLine.FindLast then begin
        #161..210
        #212..217
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivKEMPERFixlohn(PROCEDURE 73)".



        //Unsupported feature: Code Modification on "FillIndivKEMPERFixlohn(PROCEDURE 73)".

        //procedure FillIndivKEMPERFixlohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivKEMPERFixlohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                      (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      LtRec := '';
                      LtRec := LtRec + Format('101') + '^';
                      LtRec := LtRec + Format(GrEmployee."No.") + '^';

                      LtDay := Format(Date2DMY(GrPeriodEntry."To Period Date",1));
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;
                      LtMonth := Format(Date2DMY(GrPeriodEntry."To Period Date",2));
                      while StrLen(LtMonth) < 2 do begin
                        LtMonth := '0' + LtMonth;
                      end;
                      LtYear := Format(Date2DMY(GrPeriodEntry."To Period Date",3));
                      if StrLen(LtYear) = 2 then begin
                        LtYear := '20' + LtYear
                      end;
                      LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                      LtRec := LtRec + Format(GrPeriodEntry."Pay Type") + '^';

                      LtDay := Format(Date2DMY(Today,1));
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;
                      LtMonth := Format(Date2DMY(Today,2));
                      while StrLen(LtMonth) < 2 do begin
                        LtMonth := '0' + LtMonth;
                      end;
                      LtYear := Format(Date2DMY(Today,3));
                      if StrLen(LtYear) = 2 then begin
                        LtYear := '20' + LtYear
                      end;
                      LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                      LtDay := Format(Date2DMY(GrPeriodEntry."From Period Date",1));
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;
                      LtMonth := Format(Date2DMY(GrPeriodEntry."From Period Date",2));
                      while StrLen(LtMonth) < 2 do begin
                        LtMonth := '0' + LtMonth;
                      end;
                      LtYear := Format(Date2DMY(GrPeriodEntry."From Period Date",3));
                      if StrLen(LtYear) = 2 then begin
                        LtYear := '20' + LtYear
                      end;
                      LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                      LtDay := Format(Date2DMY(GrPeriodEntry."To Period Date",1));
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;
                      LtMonth := Format(Date2DMY(GrPeriodEntry."To Period Date",2));
                      while StrLen(LtMonth) < 2 do begin
                        LtMonth := '0' + LtMonth;
                      end;
                      LtYear := Format(Date2DMY(GrPeriodEntry."To Period Date",3));
                      if StrLen(LtYear) = 2 then begin
                        LtYear := '20' + LtYear
                      end;
                      LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                      LtRec := LtRec + '0^0^';
                      if GrPeriodEntry."Pay Type" <> '019' then begin
                        if GrPeriodEntry."Order No." <> GrSetup."TP/Def. Order No. unprod." then begin
                          LtRec := LtRec + Format(GrPeriodEntry."Order No.") + '^';
                          LtRec := LtRec + Format(GrPeriodEntry."Order No.") + '^';
                        end else begin
                          LtRec := LtRec + Format(GrPeriodEntry."Department No.") + '^';
                          LtRec := LtRec + Format(GrPeriodEntry."Department No.") + '^';
                        end;
                      end else begin
                        LtRec := LtRec + '0^0^';
                      end;
                      LtRec := LtRec + '0^';
                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      LtDec := '';
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal) + '0';
                          end else begin
                            LtDec := Format(LnDecimal);
                          end;
                        end;
                      end;
                      LtRec := LtRec + LtDec + '^';
                      if GrPeriodEntry."Pay Type" = '006' then begin
                        GrTimeEntry.Reset;
                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                        GrTimeEntry.SetRange(GrTimeEntry."Current Date",GrSetup."GE/Begin of Current Period");
                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'3010');
                        if GrTimeEntry.Find('-') then begin
                          if GrTimeEntry."Time Account Value" <> 0 then begin
                            LnDecimal := GrTimeEntry."Time Account Value";
                            LtDec := '';
                            if LnDecimal <> 0 then begin
                              LnI := Round(LnDecimal,1);
                              if LnI = LnDecimal then begin
                                LtDec := Format(LnDecimal) + ',00';
                              end else begin
                                LnI := Round(LnDecimal*10,1);
                                if LnI = LnDecimal*10 then begin
                                  LtDec := Format(LnDecimal) + '0';
                                end else begin
                                  LtDec := Format(LnDecimal);
                                end;
                              end;
                            end;
                            LtRec := LtRec + LtDec + '^';
                          end else begin
                            LtRec := LtRec + '0,0^';
                          end;
                        end else begin
                          LtRec := LtRec + '0,0^';
                        end;
                      end else begin
                        LtRec := LtRec + '0,0^';
                      end;
                      LtRec := LtRec + '0,0^0,0^0,0^0^';
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField046;
          GrRemarkLine."Function Description" := TgField045;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                        (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        LtRec := '';
                        LtRec := LtRec + Format('101') + '^';
                        LtRec := LtRec + Format(GrEmployee."No.") + '^';

                        LtDay := Format(Date2DMY(GrPeriodEntry."To Period Date",1));
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;
                        LtMonth := Format(Date2DMY(GrPeriodEntry."To Period Date",2));
                        while StrLen(LtMonth) < 2 do begin
                          LtMonth := '0' + LtMonth;
                        end;
                        LtYear := Format(Date2DMY(GrPeriodEntry."To Period Date",3));
                        if StrLen(LtYear) = 2 then begin
                          LtYear := '20' + LtYear
                        end;
                        LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                        LtRec := LtRec + Format(GrPeriodEntry."Pay Type") + '^';

                        LtDay := Format(Date2DMY(Today,1));
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;
                        LtMonth := Format(Date2DMY(Today,2));
                        while StrLen(LtMonth) < 2 do begin
                          LtMonth := '0' + LtMonth;
                        end;
                        LtYear := Format(Date2DMY(Today,3));
                        if StrLen(LtYear) = 2 then begin
                          LtYear := '20' + LtYear
                        end;
                        LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                        LtDay := Format(Date2DMY(GrPeriodEntry."From Period Date",1));
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;
                        LtMonth := Format(Date2DMY(GrPeriodEntry."From Period Date",2));
                        while StrLen(LtMonth) < 2 do begin
                          LtMonth := '0' + LtMonth;
                        end;
                        LtYear := Format(Date2DMY(GrPeriodEntry."From Period Date",3));
                        if StrLen(LtYear) = 2 then begin
                          LtYear := '20' + LtYear
                        end;
                        LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                        LtDay := Format(Date2DMY(GrPeriodEntry."To Period Date",1));
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;
                        LtMonth := Format(Date2DMY(GrPeriodEntry."To Period Date",2));
                        while StrLen(LtMonth) < 2 do begin
                          LtMonth := '0' + LtMonth;
                        end;
                        LtYear := Format(Date2DMY(GrPeriodEntry."To Period Date",3));
                        if StrLen(LtYear) = 2 then begin
                          LtYear := '20' + LtYear
                        end;
                        LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + '^';

                        LtRec := LtRec + '0^0^';
                        if GrPeriodEntry."Pay Type" <> '019' then begin
                          if GrPeriodEntry."Order No." <> GrSetup."TP/Def. Order No. unprod." then begin
                            LtRec := LtRec + Format(GrPeriodEntry."Order No.") + '^';
                            LtRec := LtRec + Format(GrPeriodEntry."Order No.") + '^';
                          end else begin
                            LtRec := LtRec + Format(GrPeriodEntry."Department No.") + '^';
                            LtRec := LtRec + Format(GrPeriodEntry."Department No.") + '^';
                          end;
                        end else begin
                          LtRec := LtRec + '0^0^';
                        end;
                        LtRec := LtRec + '0^';
                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        LtDec := '';
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal) + '0';
                            end else begin
                              LtDec := Format(LnDecimal);
                            end;
                          end;
                        end;
                        LtRec := LtRec + LtDec + '^';
                        if GrPeriodEntry."Pay Type" = '006' then begin
                          GrTimeEntry.Reset;
                          GrTimeEntry.SetRange(GrTimeEntry."Employee No.",GrEmployee."No.");
                          GrTimeEntry.SetRange(GrTimeEntry."Current Date",GrSetup."GE/Begin of Current Period");
                          GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",'3010');
                          if GrTimeEntry.Find('-') then begin
                            if GrTimeEntry."Time Account Value" <> 0 then begin
                              LnDecimal := GrTimeEntry."Time Account Value";
                              LtDec := '';
                              if LnDecimal <> 0 then begin
                                LnI := Round(LnDecimal,1);
                                if LnI = LnDecimal then begin
                                  LtDec := Format(LnDecimal) + ',00';
                                end else begin
                                  LnI := Round(LnDecimal*10,1);
                                  if LnI = LnDecimal*10 then begin
                                    LtDec := Format(LnDecimal) + '0';
                                  end else begin
                                    LtDec := Format(LnDecimal);
                                  end;
                                end;
                              end;
                              LtRec := LtRec + LtDec + '^';
                            end else begin
                              LtRec := LtRec + '0,0^';
                            end;
        #151..156
                        LtRec := LtRec + '0,0^0,0^0,0^0^';
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #166..174
          if GrRemarkLine.FindLast then begin
        #176..221
        #223..228
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivINSIBRZLohn(PROCEDURE 74)".

        //procedure FillIndivINSIBRZLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivINSIBRZLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;
        GwWindowMain.Open(TgField001 + TgField002 + TgField005);
        LxFilesendDat1.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
           repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
              LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
              LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
              LdDate := DMY2Date(LiDay,LiMonth,LiYear);

              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);

                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtDay := Format(LiDay);
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;

                      LtDptNo := Format(GrEmployee."Department No.");
                      if StrLen(LtDptNo) > 0 then begin
                        while StrLen(LtDptNo) < 6 do begin
                          LtDptNo := LtDptNo + ' ';
                        end;
                      end else begin
                        LtDptNo := '      ';
                      end;

                      if (GrTimeAcc."Pay Type Individual" = 'FE') or (GrTimeAcc."Pay Type Individual" = 'F') or
                         (GrTimeAcc."Pay Type Individual" = 'U') or (GrTimeAcc."Pay Type Individual" = 'UU') or
                         (GrTimeAcc."Pay Type Individual" = 'S') or (GrTimeAcc."Pay Type Individual" = 'GZ') then begin
                        LtDptNo := '5300  ';
                      end;

                      LtRec := Format(LiYear) + LtField + LtDay + LtDptNo;
                      LtPayType := GrPeriodEntry."Pay Type";

                      if LtPayType = '001' then begin
                        LtPayType := '   ';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtField := LcOutput;
                        while StrLen(LtField) < 5 do begin
                          LtField := '0' + LtField;
                        end;

                        LtFactor := '     ';
                      end else begin
                        LtField := '     ';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtFactor := LcOutput;
                        while StrLen(LtFactor) < 5 do begin
                          LtFactor := '0' + LtFactor;
                        end;
                      end;

                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtEmpl := GrEmployee."Employee No. - Payroll";
                      end else begin
                        LtEmpl := GrEmployee."No.";
                      end;

                      while StrLen(LtEmpl) < 5 do begin
                        LtEmpl := '0' + LtEmpl;
                      end;

                      GrTimeAcc.Get(GrPeriodEntry."Time Account No.");

                      if LtPayType = '8888' then begin
                        LtPayType := '   ';
                        LtFactor := '     ';

                        if (GrTimeAcc."Pay Type Individual" = 'K') or (GrTimeAcc."Pay Type Individual" = 'F') or
                           (GrTimeAcc."Pay Type Individual" = 'S') or (GrTimeAcc."Pay Type Individual" = 'KU') or
                           (GrTimeAcc."Pay Type Individual" = 'GZ') then begin
                          LtSymBez := GrTimeAcc."Pay Type Individual";

                          while StrLen(LtSymBez) < 2 do begin
                            LtSymBez := LtSymBez + ' ';
                          end;

                          LtSymUnPay := '  ';
                          PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                          if PnDecimal <> 0 then begin
                            LnI := Round(PnDecimal,1);
                            if LnI = PnDecimal then begin
                              LtDec := Format(PnDecimal,7,0) + ',00';
                            end else begin
                              LnI := Round(PnDecimal*10,1);
                              if LnI = PnDecimal*10 then begin
                                LtDec := Format(PnDecimal,9,0) + '0';
                              end else begin
                                LtDec := Format(PnDecimal,10,0);
                              end;
                            end;
                          end;
                          LcOutput := '';

                          for LiI := 1 to 10 do begin
                            LtByte := CopyStr(LtDec,LiI,1);
                            if LtByte <> '' then begin
                              LcOutput := Format(LcOutput + LtByte);
                            end;
                          end;

                          LtSymBezHrs := LcOutput;
                          while StrLen(LtSymBezHrs) < 5 do begin
                            LtSymBezHrs := '0' + LtSymBezHrs;
                          end;
                        end;
                        if (GrTimeAcc."Pay Type Individual" = 'U') then begin
                          LtSymBez := GrTimeAcc."Pay Type Individual" + ' ';
                          LtSymUnPay := '  ';
                          LtSymBezHrs := '     ';
                        end;
                        if (GrTimeAcc."Pay Type Individual" = 'FE') or (GrTimeAcc."Pay Type Individual" = 'UU') then begin
                          LtSymBez := '  ';
                          LtSymUnPay := GrTimeAcc."Pay Type Individual";
                          LtSymBezHrs := '     ';
                        end;
                      end else begin
                        LtSymBez := '  ';
                        LtSymUnPay := '  ';
                        LtSymBezHrs := '     ';
                      end;

                      LtAmount := '     ';
                      if LtPayType = '018' then begin
                        LtAmount := LtFactor;
                        LtFactor := '     ';
                      end;

                      LtRec := LtRec + LtField + LtPayType + LtFactor;
                      LtRec := LtRec + LtEmpl + LtSymBez + LtSymUnPay + LtSymBezHrs + LtAmount;

                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField047;
          GrRemarkLine."Function Description" := TgField048;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..13
        #15..23
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);
                LdDate := DMY2Date(LiDay,LiMonth,LiYear);

                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LiDay := Date2DMY(GrPeriodEntry."From Period Date",1);

                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtDay := Format(LiDay);
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;

                        LtDptNo := Format(GrEmployee."Department No.");
                        if StrLen(LtDptNo) > 0 then begin
                          while StrLen(LtDptNo) < 6 do begin
                            LtDptNo := LtDptNo + ' ';
                          end;
                        end else begin
                          LtDptNo := '      ';
                        end;

                        if (GrTimeAcc."Pay Type Individual" = 'FE') or (GrTimeAcc."Pay Type Individual" = 'F') or
                           (GrTimeAcc."Pay Type Individual" = 'U') or (GrTimeAcc."Pay Type Individual" = 'UU') or
                           (GrTimeAcc."Pay Type Individual" = 'S') or (GrTimeAcc."Pay Type Individual" = 'GZ') then begin
                          LtDptNo := '5300  ';
                        end;

                        LtRec := Format(LiYear) + LtField + LtDay + LtDptNo;
                        LtPayType := GrPeriodEntry."Pay Type";

                        if LtPayType = '001' then begin
                          LtPayType := '   ';

        #162..184
                          LtField := LcOutput;
                          while StrLen(LtField) < 5 do begin
                            LtField := '0' + LtField;
                          end;

                          LtFactor := '     ';
                        end else begin
                          LtField := '     ';

                          PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                          if PnDecimal <> 0 then begin
                            LnI := Round(PnDecimal,1);
                            if LnI = PnDecimal then begin
                              LtDec := Format(PnDecimal,7,0) + ',00';
                            end else begin
                              LnI := Round(PnDecimal*10,1);
                              if LnI = PnDecimal*10 then begin
                                LtDec := Format(PnDecimal,9,0) + '0';
                              end else begin
                                LtDec := Format(PnDecimal,10,0);
                              end;
                            end;
                          end;
                          LcOutput := '';

                          for LiI := 1 to 10 do begin
                            LtByte := CopyStr(LtDec,LiI,1);
                            if LtByte <> '' then begin
                              LcOutput := Format(LcOutput + LtByte);
                            end;
                          end;

                          LtFactor := LcOutput;
                          while StrLen(LtFactor) < 5 do begin
                            LtFactor := '0' + LtFactor;
        #95..97
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtEmpl := GrEmployee."Employee No. - Payroll";
                        end else begin
                          LtEmpl := GrEmployee."No.";
                        end;

                        while StrLen(LtEmpl) < 5 do begin
                          LtEmpl := '0' + LtEmpl;
                        end;

                        GrTimeAcc.Get(GrPeriodEntry."Time Account No.");

                        if LtPayType = '8888' then begin
                          LtPayType := '   ';
                          LtFactor := '     ';

                          if (GrTimeAcc."Pay Type Individual" = 'K') or (GrTimeAcc."Pay Type Individual" = 'F') or
                             (GrTimeAcc."Pay Type Individual" = 'S') or (GrTimeAcc."Pay Type Individual" = 'KU') or
                             (GrTimeAcc."Pay Type Individual" = 'GZ') then begin
                            LtSymBez := GrTimeAcc."Pay Type Individual";

                            while StrLen(LtSymBez) < 2 do begin
                              LtSymBez := LtSymBez + ' ';
                            end;

                            LtSymUnPay := '  ';
                            PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                            if PnDecimal <> 0 then begin
                              LnI := Round(PnDecimal,1);
                              if LnI = PnDecimal then begin
                                LtDec := Format(PnDecimal,7,0) + ',00';
                              end else begin
                                LnI := Round(PnDecimal*10,1);
                                if LnI = PnDecimal*10 then begin
                                  LtDec := Format(PnDecimal,9,0) + '0';
                                end else begin
                                  LtDec := Format(PnDecimal,10,0);
                                end;
                              end;
                            end;
                            LcOutput := '';

                            for LiI := 1 to 10 do begin
                              LtByte := CopyStr(LtDec,LiI,1);
                              if LtByte <> '' then begin
                                LcOutput := Format(LcOutput + LtByte);
                              end;
                            end;

                            LtSymBezHrs := LcOutput;
                            while StrLen(LtSymBezHrs) < 5 do begin
                              LtSymBezHrs := '0' + LtSymBezHrs;
                            end;
                          end;
                          if (GrTimeAcc."Pay Type Individual" = 'U') then begin
                            LtSymBez := GrTimeAcc."Pay Type Individual" + ' ';
                            LtSymUnPay := '  ';
                            LtSymBezHrs := '     ';
                          end;
                          if (GrTimeAcc."Pay Type Individual" = 'FE') or (GrTimeAcc."Pay Type Individual" = 'UU') then begin
                            LtSymBez := '  ';
                            LtSymUnPay := GrTimeAcc."Pay Type Individual";
                            LtSymBezHrs := '     ';
                          end;
                        end else begin
                          LtSymBez := '  ';
        #192..194

                        LtAmount := '     ';
                        if LtPayType = '018' then begin
                          LtAmount := LtFactor;
                          LtFactor := '     ';
                        end;

                        LtRec := LtRec + LtField + LtPayType + LtFactor;
                        LtRec := LtRec + LtEmpl + LtSymBez + LtSymUnPay + LtSymBezHrs + LtAmount;

                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #220..228
          if GrRemarkLine.FindLast then begin
        #230..275
        #277..282
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivGUSLogaLohn(PROCEDURE 1000000000)".



        //Unsupported feature: Code Modification on "FillIndivGUSLogaLohn(PROCEDURE 1000000000)".

        //procedure FillIndivGUSLogaLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivGUSLogaLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);

        LxFilesendDat1.TextMode(true);

        LtRec := TgText054;
        LxFilesendDat1.Write(PadStr(LtRec,127));

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := '[VARTAB];;';
                      if GrSetup2."PE/External File Org-Value" <> '' then begin
                        LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      if GrEmployee."Contract No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrEmployee."No." + ';;;;';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                        if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                           (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                          LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                        end else begin
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                            LtRec := LtRec + LcOutput + ';;;;' + GrPeriodEntry."Department No." + ';;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                              LtRec := ';;;' + LtRec + LcOutput + ';' + GrPeriodEntry."Department No." + ';;;;';
                            end else begin
                              LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                      end;

                      LdDate := GrPeriodEntry."From Period Date";
                      if GrSetup2."PE/Enter Period Date + 1" then begin
                        LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                      end;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';TEMPVISION;';

                      LdDate := Today;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                      LxFilesendDat1.Write(PadStr(LtRec,127));

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        GiPayCount := 0;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivLogaFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivLogaFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivLogaFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivLogaFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivLogaFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivLogaFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivLogaFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(PadStr(LtRec,127));
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField041;
          GrRemarkLine."Function Description" := TgField042;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        #20..28
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := '[VARTAB];;';
                        if GrSetup2."PE/External File Org-Value" <> '' then begin
                          LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        if GrEmployee."Contract No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrEmployee."No." + ';;;;';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,10,0);
        #90..92
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                          if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                             (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                            LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                              LtRec := LtRec + LcOutput + ';;;;' + GrPeriodEntry."Department No." + ';;;;';
                            end else begin
                              if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                                LtRec := ';;;' + LtRec + LcOutput + ';' + GrPeriodEntry."Department No." + ';;;;';
                              end else begin
                                LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                              end;
                            end;
                          end;
                        end else begin
                          LtRec := LtRec + ';' + LcOutput + ';;;' + GrPeriodEntry."Department No." + ';;;;';
                        end;

                        LdDate := GrPeriodEntry."From Period Date";
                        if GrSetup2."PE/Enter Period Date + 1" then begin
                          LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                        end;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';TEMPVISION;';

                        LdDate := Today;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                        LxFilesendDat1.Write(PadStr(LtRec,127));

        #236..238
                until GrPeriodEntry.Next = 0;
              end;
        #152..160
        #162..171
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivLogaFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivLogaFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #192..204
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #67..69
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #191..193
                    end;
        #205..210
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivLogaFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #251..255
        #257..265
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then
                GoRegion := GrEmployee."State No.";
              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #221..223
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivLogaFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(PadStr(LtRec,127));
        #235..239
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #312..319
          if GrRemarkLine.FindLast then begin
        #321..366
        #368..373
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivNIETSAGELohn(PROCEDURE 1000000001)".



        //Unsupported feature: Code Modification on "FillIndivNIETSAGELohn(PROCEDURE 1000000001)".

        //procedure FillIndivNIETSAGELohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivNIETSAGELohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        GrPeriodEntry.Reset;
        GrPeriodEntry.SetRange("Process No.",GiProc);
        if GrPeriodEntry.Find('-') then begin
          LtMonth := Format(Date2DMY(GrPeriodEntry."To Period Date",2));
          while StrLen(LtMonth) < 2 do begin
            LtMonth := '0' + LtMonth;
          end;
        end;

        LtFilename := LtFilename + '020410' +  LtMonth;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" > 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                      (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := '';
                      LtRec := LtRec + LtMonth;

                      LtEmplNr := Format(GrEmployee."No.");
                      while StrLen(LtEmplNr) < 6 do begin
                        LtEmplNr := '0' + LtEmplNr;
                      end;

                      LtRec := LtRec + LtEmplNr;

                      LtPayType := Format(GrPeriodEntry."Pay Type");
                      while StrLen(LtPayType) < 3 do begin
                        LtPayType := '0' + LtPayType;
                      end;

                      LtRec := LtRec + LtPayType;

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01);
                      LtDec := '000,00';
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal) + '0';
                          end else begin
                            LtDec := Format(LnDecimal);
                          end;
                        end;
                      end;
                      while StrLen(LtDec) < 6 do begin
                        LtDec := '0' + LtDec;
                      end;

                      if StrPos(LtDec,',') <> 0 then begin
                        LtDec := CopyStr(LtDec,1,3) + ':' + CopyStr(LtDec,5,2);
                      end;

                      LtRec := LtRec + LtDec;
                      LtRec := LtRec + '000.00';
                      LtRec := LtRec + '000000000000000';

                      LtRec := GuStdServices.TvAscii2Ansi(LtRec);
                      LxFilesendDat.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField049;
          GrRemarkLine."Function Description" := TgField050;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
        #27..35
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" > 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                        (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := '';
                        LtRec := LtRec + LtMonth;

                        LtEmplNr := Format(GrEmployee."No.");
                        while StrLen(LtEmplNr) < 6 do begin
                          LtEmplNr := '0' + LtEmplNr;
                        end;

                        LtRec := LtRec + LtEmplNr;

                        LtPayType := Format(GrPeriodEntry."Pay Type");
                        while StrLen(LtPayType) < 3 do begin
                          LtPayType := '0' + LtPayType;
                        end;

                        LtRec := LtRec + LtPayType;

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01);
                        LtDec := '000,00';
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal) + '0';
                            end else begin
                              LtDec := Format(LnDecimal);
                            end;
                          end;
                        end;
                        while StrLen(LtDec) < 6 do begin
                          LtDec := '0' + LtDec;
                        end;

                        if StrPos(LtDec,',') <> 0 then begin
                          LtDec := CopyStr(LtDec,1,3) + ':' + CopyStr(LtDec,5,2);
                        end;

                        LtRec := LtRec + LtDec;
                        LtRec := LtRec + '000.00';
                        LtRec := LtRec + '000000000000000';

                        LtRec := GuStdServices.TvAscii2Ansi(LtRec);
                        LxFilesendDat.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #99..107
          if GrRemarkLine.FindLast then begin
        #109..154
        #156..161
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivHANSALOGLohn(PROCEDURE 61)".



        //Unsupported feature: Code Modification on "FillIndivHANSALOGLohn(PROCEDURE 61)".

        //procedure FillIndivHANSALOGLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHANSALOGLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" > 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                      (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := 'V1';

                      LtByte := GrEmployee."Company No.";
                      while StrLen(LtByte) < 3 do begin
                        LtByte := '0' + LtByte;
                      end;

                      LtRec := LtRec + LtByte;

                      LtByte := GrEmployee."No.";
                      while StrLen(LtByte) < 5 do begin
                        LtByte := '0' + LtByte;
                      end;

                      LtRec := LtRec + LtByte;

                      LtByte := '0';
                      if GrPeriodEntry."To Period Date" =
                         GuStdServices.TvGoMonth(GrSetup."GE/End of Current Period",-1,false,true) then begin
                        LtByte := '3';
                      end;

                      LtRec := LtRec + LtByte;

                      LtByte := Format(Date2DMY(GrSetup."GE/End of Current Period",2));
                      while StrLen(LtByte) < 2 do begin
                        LtByte := '0' + LtByte;
                      end;

                      LtRec := LtRec + LtByte;

                      LtByte := GrPeriodEntry."Pay Type";
                      while StrLen(LtByte) < 3 do begin
                        LtByte := '0' + LtByte;
                      end;

                      LtRec := LtRec + LtByte;
                      repeat
                        if LnDecimal >= 1000 then begin
                          LnCut := 999;
                          LnDecimal := LnDecimal - 999;
                        end else begin
                          LnCut := LnDecimal;
                          LnDecimal := 0;
                        end;

                        LtDec := '000000';
                        if LnCut <> 0 then begin
                          LnI := Round(LnCut,1);
                          if LnI = LnCut then begin
                            LtDec := Format(LnCut) + ',00';
                          end else begin
                            LnI := Round(LnCut*10,1);
                            if LnI = LnCut*10 then begin
                              LtDec := Format(LnCut) + '0';
                            end else begin
                              LtDec := Format(LnCut);
                            end;
                          end;
                        end;
                        if StrPos(LtDec,',') > 0 then begin
                          LtDec := DelStr(LtDec,StrPos(LtDec,','),1);
                        end;
                        while StrLen(LtDec) < 6 do begin
                          LtDec := '0' + LtDec;
                        end;

                        LtPuffer := LtRec;

                        LtRec := LtRec + LtDec;
                        LtRec := LtRec + '000000000000000000000000000000000000000000';
                        LtRec := LtRec + '                          ';

                        LtByte := Format(Date2DMY(GrSetup."GE/End of Current Period",3));
                        LtRec := LtRec + LtByte;

                        LxFilesendDat.Write(LtRec);

                        LtRec := LtPuffer;
                      until LnDecimal = 0;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField049;
          GrRemarkLine."Function Description" := TgField050;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" > 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                        (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := 'V1';

                        LtByte := GrEmployee."Company No.";
                        while StrLen(LtByte) < 3 do begin
                          LtByte := '0' + LtByte;
                        end;

                        LtRec := LtRec + LtByte;

                        LtByte := GrEmployee."No.";
                        while StrLen(LtByte) < 5 do begin
                          LtByte := '0' + LtByte;
                        end;

                        LtRec := LtRec + LtByte;

                        LtByte := '0';
                        if GrPeriodEntry."To Period Date" =
                           GuStdServices.TvGoMonth(GrSetup."GE/End of Current Period",-1,false,true) then begin
                          LtByte := '3';
                        end;

                        LtRec := LtRec + LtByte;

                        LtByte := Format(Date2DMY(GrSetup."GE/End of Current Period",2));
                        while StrLen(LtByte) < 2 do begin
                          LtByte := '0' + LtByte;
                        end;

                        LtRec := LtRec + LtByte;

                        LtByte := GrPeriodEntry."Pay Type";
                        while StrLen(LtByte) < 3 do begin
                          LtByte := '0' + LtByte;
                        end;

                        LtRec := LtRec + LtByte;
                        repeat
                          if LnDecimal >= 1000 then begin
                            LnCut := 999;
                            LnDecimal := LnDecimal - 999;
                          end else begin
                            LnCut := LnDecimal;
                            LnDecimal := 0;
                          end;

                          LtDec := '000000';
                          if LnCut <> 0 then begin
                            LnI := Round(LnCut,1);
                            if LnI = LnCut then begin
                              LtDec := Format(LnCut) + ',00';
                            end else begin
                              LnI := Round(LnCut*10,1);
                              if LnI = LnCut*10 then begin
                                LtDec := Format(LnCut) + '0';
                              end else begin
                                LtDec := Format(LnCut);
                              end;
                            end;
                          end;
                          if StrPos(LtDec,',') > 0 then begin
                            LtDec := DelStr(LtDec,StrPos(LtDec,','),1);
                          end;
                          while StrLen(LtDec) < 6 do begin
                            LtDec := '0' + LtDec;
                          end;

                          LtPuffer := LtRec;

                          LtRec := LtRec + LtDec;
                          LtRec := LtRec + '000000000000000000000000000000000000000000';
                          LtRec := LtRec + '                          ';

                          LtByte := Format(Date2DMY(GrSetup."GE/End of Current Period",3));
                          LtRec := LtRec + LtByte;

                          LxFilesendDat.Write(LtRec);

                          LtRec := LtPuffer;
                        until LnDecimal = 0;
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #122..130
          if GrRemarkLine.FindLast then begin
        #132..177
        #179..184
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivSKYDatevLohn(PROCEDURE 1140002)".

        //procedure FillIndivSKYDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivSKYDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        if GrSetup."CC/Payroll Dest. Path/Sums 2" <> '' then begin
          LxFilesendDat2.CreateTempFile;
          LtFilename2 := LxFilesendDat2.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);
        LxFilesendDat2.TextMode(true);

        LbFirst1 := true;
        LbFirst2 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=112468';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=10600';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                        LbFirst2 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat2.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat2.Write(LtDest);
                        LtConsultant := 'BeraterNr=112468';
                        LxFilesendDat2.Write(LtConsultant);
                        LtCompany := 'MandantenNr=10684';
                        LxFilesendDat2.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat2.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat2.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;';
                        LxFilesendDat2.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat2.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtCar + LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" <> '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + '1;';
                      end;
                      if GrPeriodEntry."Pay Type" <> '9999' then begin
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      end;
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      if GrEmployee."Pay Group No." = '1' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                      if GrEmployee."Pay Group No." = '2' then begin
                        LxFilesendDat2.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        LxFilesendDat2.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 2");
        LxFilesendDat2.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        #28..36
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) and (GrEmployee."Pay Group No." = '1') then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=112468';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=10600';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        if (LbFirst2 = true) and (GrEmployee."Pay Group No." = '2') then begin
                          LbFirst2 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat2.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat2.Write(LtDest);
                          LtConsultant := 'BeraterNr=112468';
                          LxFilesendDat2.Write(LtConsultant);
                          LtCompany := 'MandantenNr=10684';
                          LxFilesendDat2.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat2.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat2.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;';
                          LxFilesendDat2.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat2.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrSetup."GE/Begin of Current Period",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrSetup."GE/Begin of Current Period",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtCar + LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" <> '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + '1;';
                        end;
                        if GrPeriodEntry."Pay Type" <> '9999' then begin
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        end;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        if GrEmployee."Pay Group No." = '1' then begin
                          LxFilesendDat1.Write(LtRec);
                        end;
                        if GrEmployee."Pay Group No." = '2' then begin
                          LxFilesendDat2.Write(LtRec);
                        end;
        #149..151
                until GrPeriodEntry.Next = 0;
              end;
        #154..162
          if GrRemarkLine.FindLast then begin
        #164..212
        #214..219
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivKLUGSPLohn(PROCEDURE 62)".

        //procedure FillIndivKLUGSPLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FÜLLENINDIVKLUGSPLOHN

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
        #4..86
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
        #94..126
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..89
          if GrRemarkLine.FindLast then begin
        #91..129
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivBARTSCHDatevLohn(PROCEDURE 1140003)".

        //procedure FillIndivBARTSCHDatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivBARTSCHDatevLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtAbsender := TlText001;
                        LxFilesendDat1.Write(LtAbsender);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtVersion_S:='Version_SST=1.0';
                        LxFilesendDat1.Write(LtVersion_S);
                        LtVersion_D:='Version_DB=5.0A';
                        LxFilesendDat1.Write(LtVersion_D);
                        LtConsultant := 'BeraterNr=202629';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=00002';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtStringbegrenzer := TlText002;
                        LxFilesendDat1.Write(LtStringbegrenzer);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas :=
                          '21;u_lod_bwd_buchung_standard;pnr#bwd;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      LtCar := '21;';
                      LtRec:= LtCar;
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;

                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;       //monat
                      end;
                      LtRec := LtRec + LtDay + '/' + LtField + '/';

                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;
                      LtRec := LtRec + LcOutput + ';';

                      if GrPeriodEntry."Time Account Formatting" =
                         GrPeriodEntry."Time Account Formatting"::Hours then begin
                        LtRec := LtRec + '1';
                      end;
                      LtRec := LtRec + ';';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtAbsender := TlText001;
                          LxFilesendDat1.Write(LtAbsender);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtVersion_S:='Version_SST=1.0';
                          LxFilesendDat1.Write(LtVersion_S);
                          LtVersion_D:='Version_DB=5.0A';
                          LxFilesendDat1.Write(LtVersion_D);
                          LtConsultant := 'BeraterNr=202629';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=00002';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtStringbegrenzer := TlText002;
                          LxFilesendDat1.Write(LtStringbegrenzer);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas :=
                            '21;u_lod_bwd_buchung_standard;pnr#bwd;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        LtCar := '21;';
                        LtRec:= LtCar;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;

                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;       //monat
                        end;
                        LtRec := LtRec + LtDay + '/' + LtField + '/';

                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;
                        LtRec := LtRec + LcOutput + ';';

                        if GrPeriodEntry."Time Account Formatting" =
                           GrPeriodEntry."Time Account Formatting"::Hours then begin
                          LtRec := LtRec + '1';
                        end;
                        LtRec := LtRec + ';';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #129..137
          if GrRemarkLine.FindLast then begin
        #139..183
        #185..190
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivHIMLogaLohn(PROCEDURE 1140004)".



        //Unsupported feature: Code Modification on "FillIndivHIMLogaLohn(PROCEDURE 1140004)".

        //procedure FillIndivHIMLogaLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivHIMLogaLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LtRec := TgText054;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LtRec := '[VARTAB];;';
                      if GrSetup2."PE/External File Org-Value" <> '' then begin
                        LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      if GrEmployee."Contract No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      LtRec := LtRec + GrEmployee."No." + ';;;;';
                      LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                        if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                           (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                          LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                        end else begin
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                            LtRec := LtRec + LcOutput + ';;;;;;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                              LtRec := ';;;' + LtRec + LcOutput + ';;;;;';
                            end else begin
                              LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                      end;

                      LdDate := GrPeriodEntry."From Period Date";
                      if (GrSetup2."PE/Enter Period Date + 1" = true) and
                         (GrTimeAcc."Journal - Copy 1.Day" = false) then begin
                        LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                      end;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';TEMPV;';

                      LdDate := Today;

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '-';

                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        GiPayCount := 0;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivLogaFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivLogaFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivLogaFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivLogaFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivLogaFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivLogaFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivLogaFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivLogaFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField041;
          GrRemarkLine."Function Description" := TgField042;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
        #18..26
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LtRec := '[VARTAB];;';
                        if GrSetup2."PE/External File Org-Value" <> '' then begin
                          LtRec := LtRec + GrSetup2."PE/External File Org-Value" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        if GrEmployee."Contract No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Contract No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        LtRec := LtRec + GrEmployee."No." + ';;;;';
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,10,0);
        #88..90
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                          if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                             (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) then begin
                            LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                              LtRec := LtRec + LcOutput + ';;;;;;;;';
                            end else begin
                              if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                                LtRec := ';;;' + LtRec + LcOutput + ';;;;;';
                              end else begin
                                LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                              end;
                            end;
                          end;
                        end else begin
                          LtRec := LtRec + ';' + LcOutput + ';;;;;;;';
                        end;

                        LdDate := GrPeriodEntry."From Period Date";
                        if (GrSetup2."PE/Enter Period Date + 1" = true) and
                           (GrTimeAcc."Journal - Copy 1.Day" = false) then begin
                          LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                        end;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';TEMPV;';

                        LdDate := Today;

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '-';

                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';;;;;;;;;;;;;;';

                        LxFilesendDat1.Write(LtRec);

        #235..237
                until GrPeriodEntry.Next = 0;
              end;
        #151..159
        #161..170
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivLogaFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivLogaFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #191..203
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #65..67
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivLogaFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #190..192
                    end;
        #204..209
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivLogaFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #250..254
        #256..264
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then
                GoRegion := GrEmployee."State No.";
              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #220..222
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivLogaFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #234..238
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #311..318
          if GrRemarkLine.FindLast then begin
        #320..365
        #367..372
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivBIODatevLohn(PROCEDURE 1113500012)".

        //procedure FillIndivBIODatevLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivBIODatevLohn


        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      if (LbFirst1 = true) then begin
                        LbFirst1 := false;
                        LtGeneral := '[Allgemein]';
                        LxFilesendDat1.Write(LtGeneral);
                        LtDest := 'Ziel=LODAS';
                        LxFilesendDat1.Write(LtDest);
                        LtConsultant := 'BeraterNr=255157';
                        LxFilesendDat1.Write(LtConsultant);
                        LtCompany := 'MandantenNr=1';
                        LxFilesendDat1.Write(LtCompany);
                        LtDate := 'Datumsformat=TT/MM/JJJJ';
                        LxFilesendDat1.Write(LtDate);
                        LtRecDescr := '[Satzbeschreibung]';
                        LxFilesendDat1.Write(LtRecDescr);
                        LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                        LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                        LxFilesendDat1.Write(LtRecLodas);
                        LtMovement := '[Bewegungsdaten]';
                        LxFilesendDat1.Write(LtMovement);
                      end;

                      LtCar := '3;';
                      LtDay := '01';
                      LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtDay + '/' + LtField + '/';
                      LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;

                      LtRec := LtCar + LtRec + LtField + ';';

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      LtRec := LtRec + LcOutput + ';';
                      if GrTimeAcc."Datev/AK" > '' then begin
                        LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;
                      if GrTimeAcc."Datev/AK without Pay Type" = true then begin
                        LtRec := LtRec + ';';
                      end else begin
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      end;
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;
                      LtRec := LtRec + GrPeriodEntry."Department No." + ';';

                      LxFilesendDat1.Write(LtRec);

                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField027;
          GrRemarkLine."Function Description" := TgField028;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        LxFilesendDat1.Write(LtRec);

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //FillIndivBIODatevLohn
        #3..17
        #19..27
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        if (LbFirst1 = true) then begin
                          LbFirst1 := false;
                          LtGeneral := '[Allgemein]';
                          LxFilesendDat1.Write(LtGeneral);
                          LtDest := 'Ziel=LODAS';
                          LxFilesendDat1.Write(LtDest);
                          LtConsultant := 'BeraterNr=255157';
                          LxFilesendDat1.Write(LtConsultant);
                          LtCompany := 'MandantenNr=1';
                          LxFilesendDat1.Write(LtCompany);
                          LtDate := 'Datumsformat=TT/MM/JJJJ';
                          LxFilesendDat1.Write(LtDate);
                          LtRecDescr := '[Satzbeschreibung]';
                          LxFilesendDat1.Write(LtRecDescr);
                          LtRecLodas := '3;u_lod_bwd_buchung_standard;abrechnung_zeitraum#bwd;bs_wert_butab#bwd;bs_nr#bwd;la_eigene#bwd;';
                          LtRecLodas := LtRecLodas + 'pnr#bwd;kostenstelle#bwd;';
                          LxFilesendDat1.Write(LtRecLodas);
                          LtMovement := '[Bewegungsdaten]';
                          LxFilesendDat1.Write(LtMovement);
                        end;

                        LtCar := '3;';
                        LtDay := '01';
                        LiMonth := Date2DMY(GrPeriodEntry."From Period Date",2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtDay + '/' + LtField + '/';
                        LiYear := Date2DMY(GrPeriodEntry."From Period Date",3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;

                        LtRec := LtCar + LtRec + LtField + ';';

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;
                        LcOutput := '';

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        LtRec := LtRec + LcOutput + ';';
                        if GrTimeAcc."Datev/AK" > '' then begin
                          LtRec := LtRec + GrTimeAcc."Datev/AK" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;
                        if GrTimeAcc."Datev/AK without Pay Type" = true then begin
                          LtRec := LtRec + ';';
                        end else begin
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        end;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;
                        LtRec := LtRec + GrPeriodEntry."Department No." + ';';

                        LxFilesendDat1.Write(LtRec);

                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #125..133
          if GrRemarkLine.FindLast then begin
        #135..182
        #184..189
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivBIODatevFehl(PROCEDURE 1113500013)".



        //Unsupported feature: Code Modification on "FillIndivBIODatevFehl(PROCEDURE 1113500013)".

        //procedure FillIndivBIODatevFehl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivBIODatevFehl
        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat1.CreateTempFile;
          LtFilename1 := LxFilesendDat1.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        LbFirst1 := true;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat

              if (LbFirst1 = true) then begin
                LbFirst1 := false;
                LtGeneral := '[Allgemein]';
                LxFilesendDat1.Write(LtGeneral);
                LtDest := 'Ziel=LODAS';
                LxFilesendDat1.Write(LtDest);
                LtConsultant := 'BeraterNr=255157';
                LxFilesendDat1.Write(LtConsultant);
                LtCompany := 'MandantenNr=1';
                LxFilesendDat1.Write(LtCompany);
                LtDate := 'Datumsformat=TT/MM/JJJJ';
                LxFilesendDat1.Write(LtDate);
                LtRecDescr := '[Satzbeschreibung]';
                LxFilesendDat1.Write(LtRecDescr);
                LtRecLodas := '4;u_lod_bwd_fehlzeiten;pnr#bwd;datum_von_ttmmjjjj#bwd;datum_bis_ttmmjjjj#bwd;grund_fehlzeiten#bwd';
                LxFilesendDat1.Write(LtRecLodas);
                LtMovement := '[Bewegungsdaten]';
                LxFilesendDat1.Write(LtMovement);
              end;

              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivBIODatevFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivBIODatevFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivBIODatevFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat1.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivBIODatevFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat1.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivBIODatevFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivBIODatevFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat1.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivBIODatevFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat1.Write(LtRec);
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
            LtRec := FillIndivBIODatevFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat1.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then
              GoRegion := GrEmployee."State No.";
            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivBIODatevFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat1.Write(PadStr(LtRec,127));
                      end;
                    end;
                  end;
                end;
              end;
              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        LxFilesendDat1.Write(LtRec);
        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //FillIndivBIODatevFehl

        #2..19
        #21..29
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat

                if (LbFirst1 = true) then begin
                  LbFirst1 := false;
                  LtGeneral := '[Allgemein]';
                  LxFilesendDat1.Write(LtGeneral);
                  LtDest := 'Ziel=LODAS';
                  LxFilesendDat1.Write(LtDest);
                  LtConsultant := 'BeraterNr=255157';
                  LxFilesendDat1.Write(LtConsultant);
                  LtCompany := 'MandantenNr=1';
                  LxFilesendDat1.Write(LtCompany);
                  LtDate := 'Datumsformat=TT/MM/JJJJ';
                  LxFilesendDat1.Write(LtDate);
                  LtRecDescr := '[Satzbeschreibung]';
                  LxFilesendDat1.Write(LtRecDescr);
                  LtRecLodas := '4;u_lod_bwd_fehlzeiten;pnr#bwd;datum_von_ttmmjjjj#bwd;datum_bis_ttmmjjjj#bwd;grund_fehlzeiten#bwd';
                  LxFilesendDat1.Write(LtRecLodas);
                  LtMovement := '[Bewegungsdaten]';
                  LxFilesendDat1.Write(LtMovement);
                end;

                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivBIODatevFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivBIODatevFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(LtRec);
        #71..83
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivBIODatevFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #70..72
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivBIODatevFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat1.Write(LtRec);
                            end;
        #100..103
        #84..89
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
              LtRec := FillIndivBIODatevFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat1.Write(LtRec);
              end;
        #130..134
        #136..144
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then
                GoRegion := GrEmployee."State No.";
              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #113..115
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivBIODatevFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat1.Write(PadStr(LtRec,127));
        #175..177
                  end;
                end;
                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #191..199
        */
        //end;


        //Unsupported feature: Code Modification on "FillIndivAddisonLohn(PROCEDURE 1000000006)".

        //procedure FillIndivAddisonLohn();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivAddisonLohn

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                       GrEmployee.Reset;
                       GrEmployee.SetRange(GrEmployee."No.",GrPeriodEntry."Employee No.");
                       if GrEmployee.Find('-') then begin
                         LtRec := GrEmployee."Company No." + ';'; // Firma
                       end else begin;
                         LtRec := ';'; // Firma
                      end;
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;

                      LtRec := LtRec + GrPeriodEntry."Pay Type";
                      LtRec := LtRec + GrPeriodEntry."Department No.";
                      LtRec := LtRec + ';'; // Kostenträger
                      LtRec := LtRec + ';'; // Abrechnungstag

                      LtDay := Format(Date2DMY(GrPeriodEntry."From Period Date",1));
                      while StrLen(LtDay) < 2 do begin
                        LtDay := '0' + LtDay;
                      end;
                      LtMonth := Format(Date2DMY(GrPeriodEntry."From Period Date",2));
                      while StrLen(LtMonth) < 2 do begin
                        LtMonth := '0' + LtMonth;
                      end;
                      LtYear := Format(Date2DMY(GrPeriodEntry."From Period Date",3));
                      if StrLen(LtYear) = 2 then begin
                        LtYear := '20' + LtYear;
                      end;

                      LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + ';';
                      LtRec := LtRec + ';'; // Lohnsatz
                      LtRec := LtRec + ';'; // Prozentsatz

                      PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if PnDecimal <> 0 then begin
                        LnI := Round(PnDecimal,1);
                        if LnI = PnDecimal then begin
                          LtDec := Format(PnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(PnDecimal*10,1);
                          if LnI = PnDecimal*10 then begin
                            LtDec := Format(PnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(PnDecimal,10,0);
                          end;
                        end;
                      end;

                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                        LtRec := LtRec + LcOutput + ';;;';
                      end else begin
                        if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours then begin
                          LtRec := LtRec + ';' + LcOutput + ';;';
                        end else begin
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                            LtRec := LtRec + ';;' + LcOutput + ';';
                          end else begin
                            LtRec := LtRec + ';;;';
                          end;
                        end;
                      end;
                      LxFilesendDat.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField056;
          GrRemarkLine."Function Description" := TgField057;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin
                         GrEmployee.Reset;
                         GrEmployee.SetRange(GrEmployee."No.",GrPeriodEntry."Employee No.");
                         if GrEmployee.Find('-') then begin
                           LtRec := GrEmployee."Company No." + ';'; // Firma
                         end else begin;
                           LtRec := ';'; // Firma
                        end;
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;

                        LtRec := LtRec + GrPeriodEntry."Pay Type";
                        LtRec := LtRec + GrPeriodEntry."Department No.";
                        LtRec := LtRec + ';'; // Kostenträger
                        LtRec := LtRec + ';'; // Abrechnungstag

                        LtDay := Format(Date2DMY(GrPeriodEntry."From Period Date",1));
                        while StrLen(LtDay) < 2 do begin
                          LtDay := '0' + LtDay;
                        end;
                        LtMonth := Format(Date2DMY(GrPeriodEntry."From Period Date",2));
                        while StrLen(LtMonth) < 2 do begin
                          LtMonth := '0' + LtMonth;
                        end;
                        LtYear := Format(Date2DMY(GrPeriodEntry."From Period Date",3));
                        if StrLen(LtYear) = 2 then begin
                          LtYear := '20' + LtYear;
                        end;

                        LtRec := LtRec + LtDay + '.' + LtMonth + '.' + LtYear + ';';
                        LtRec := LtRec + ';'; // Lohnsatz
                        LtRec := LtRec + ';'; // Prozentsatz

                        PnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if PnDecimal <> 0 then begin
                          LnI := Round(PnDecimal,1);
                          if LnI = PnDecimal then begin
                            LtDec := Format(PnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(PnDecimal*10,1);
                            if LnI = PnDecimal*10 then begin
                              LtDec := Format(PnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(PnDecimal,10,0);
                            end;
                          end;
                        end;

                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                          LtRec := LtRec + LcOutput + ';;;';
                        end else begin
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours then begin
                            LtRec := LtRec + ';' + LcOutput + ';;';
                          end else begin
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                              LtRec := LtRec + ';;' + LcOutput + ';';
                            end else begin
                              LtRec := LtRec + ';;;';
                            end;
                          end;
                        end;
                        LxFilesendDat.Write(LtRec);
                      end;
                    end;
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #112..120
          if GrRemarkLine.FindLast then begin
        #122..167
        #169..174
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LbLoop) (VariableCollection) on "FillIndivNAPAExt(PROCEDURE 1000000005)".



        //Unsupported feature: Code Modification on "FillIndivNAPAExt(PROCEDURE 1000000005)".

        //procedure FillIndivNAPAExt();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillIndivNAPAExt

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
          LxFilesendDat.CreateTempFile;
          LtFilename := LxFilesendDat.Name;
        end else begin
          Message(TgText021);
          exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat.TextMode(true);

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GrPeriodEntry.Reset;
            GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
            GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
            GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
            if GrPeriodEntry.Find('-') then begin
              repeat
                if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                  if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                      LdDate := GrPeriodEntry."From Period Date";
                      if GrSetup2."PE/Enter Period Date + 1" then begin
                        LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                      end;

                      //A
                      LiDay := Date2DMY(LdDate,1);
                      LtField := Format(LiDay);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtField + '.';

                      LiMonth := Date2DMY(LdDate,2);
                      LtField := Format(LiMonth);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + '.';

                      LiYear := Date2DMY(LdDate,3);
                      LtField := Format(LiYear);
                      while StrLen(LtField) < 2 do begin
                        LtField := '0' + LtField;
                      end;
                      LtRec := LtRec + LtField + ';';

                      //B C D E
                      LtRec := LtRec + ';;;;';

                      //F
                      if GrEmployee."Employee No. - Payroll" <> '' then begin
                        LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                      end else begin
                        LtRec := LtRec + GrEmployee."No." + ';';
                      end;

                      //G
                      if ((GrPeriodEntry."Pay Type" <> 'PROD') and
                         (GrPeriodEntry."Pay Type" <> 'UNPROD')) then begin
                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                      end else begin
                        LtRec := LtRec + ';';
                      end;

                      LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                      if LnDecimal <> 0 then begin
                        LnI := Round(LnDecimal,1);
                        if LnI = LnDecimal then begin
                          LtDec := Format(LnDecimal,7,0) + ',00';
                        end else begin
                          LnI := Round(LnDecimal*10,1);
                          if LnI = LnDecimal*10 then begin
                            LtDec := Format(LnDecimal,9,0) + '0';
                          end else begin
                            LtDec := Format(LnDecimal,10,0);
                          end;
                        end;
                      end;
                      LcOutput := '';
                      for LiI := 1 to 10 do begin
                        LtByte := CopyStr(LtDec,LiI,1);
                        if LtByte <> '' then begin
                          LcOutput := Format(LcOutput + LtByte);
                        end;
                      end;

                      //H
                      if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                        if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                           (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) or
                           (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Unit) then begin
                          LtRec := LtRec + LcOutput + ';;;;;;';
                        end else begin
                          //I
                          if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                            LtRec := LtRec + ';' + LcOutput + ';;;;;';
                          end else begin
                            //K
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                              LtRec := LtRec + ';;;' + LcOutput + ';;;';
                            end else begin
                            //L
                              LtRec := LtRec + ';;;;;;';
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := LtRec + ';;;;;;';
                      end;

                      //N bis U
                      LtRec := LtRec + GrPeriodEntry."Department No." + ';;;;;;;;';

                      if ((GrPeriodEntry."Pay Type" = 'PROD') or
                         (GrPeriodEntry."Pay Type" = 'UNPROD')) then begin
                        if GrPeriodEntry."Pay Type" = 'PROD' then begin
                          LtRec := LtRec + ';;;;;;;;' + '1' + ';';
                        end else begin
                          LtRec := LtRec + ';;;;;;;;' + '2' + ';';
                        end;
                      end else begin
                        LtRec := LtRec + ';';
                      end;

                      LxFilesendDat.Write(LtRec);
                    end;
                  end;
                end;
              until GrPeriodEntry.Next = 0;
            end;
          until GrEmployee.Next = 0;
        end;

        GdDateOld := 0D;
        GcTimeAccAbsOld := '';
        GbwoToDateOld := false;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            repeat
              if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      if GdDateOld = 0D then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                      end else begin
                        if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                          LtRec := FillIndivNAPAExtFehlSatz;
                          if LtRec <> '' then begin
                            LxFilesendDat.Write(LtRec);
                          end;
                        end;
                      end;
                    end else begin
                      LtRec := FillIndivNAPAExtFehlSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat.Write(LtRec);
                      end;
                    end;
                  end else begin
                    LtRec := FillIndivNAPAExtFehlSatz;
                    if LtRec <> '' then begin
                      LxFilesendDat.Write(LtRec);
                    end;
                  end;
                end else begin
                  LtRec := FillIndivNAPAExtFehlSatz;
                  if LtRec <> '' then begin
                    LxFilesendDat.Write(LtRec);
                  end;
                  if GdDate = GrTimePlan."Current Date" then begin
                    if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivNAPAExtFehlHalb(1);
                          if LtRec <> '' then begin
                            LxFilesendDat.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                    if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                          LtRec := FillIndivNAPAExtFehlHalb(2);
                          if LtRec <> '' then begin
                            LxFilesendDat.Write(LtRec);
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end else begin
                LtRec := FillIndivNAPAExtFehlSatz;
                if LtRec <> '' then begin
                  LxFilesendDat.Write(LtRec);
                end;
              end;

              GdDate := GdDate + 1;
            until GdDate > GdToDat;

            LtRec := FillIndivNAPAExtFehlSatz;
            if LtRec <> '' then begin
              LxFilesendDat.Write(LtRec);
            end;
          until GrEmployee.Next = 0;
        end;

        GrEmployee.Reset;
        UserFilter;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive",false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive",false);
        if GtFilterPayGroup <> '' then
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);

            GdDate := GdFrDat;
            GoRegion := GrSetup."GE/State No.";
            if GrEmployee."State No." > 0 then begin
              GoRegion := GrEmployee."State No.";
            end;

            repeat
              GrCalendar.Reset;
              GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
              GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
              if GrCalendar.Find('-') then begin
                if (GrCalendar."TA No. Public Holiday" <> '') and
                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                  if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                    LbFlag := true;
                    if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                      if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                        if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                           (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                          GrTAGrLine.Reset;
                          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                          if GrTAGrLine.Find('-') then begin
                            repeat
                              if GrTAGrLine."Time Account No." <> '' then begin
                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                  LbFlag := false;
                                end;
                              end;
                            until (LbFlag = false) or (GrTAGrLine.Next = 0);
                          end;
                        end;
                      end;
                    end;
                    if LbFlag then begin
                      GdDateOld := GdDate;
                      GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                      LtRec := FillIndivNAPAExtFeiSatz;
                      if LtRec <> '' then begin
                        LxFilesendDat.Write(LtRec);
                      end;
                    end;
                  end;
                end;
              end;

              GdDate := GdDate + 1;
            until GdDate > GdToDat;
          until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
          GiProcOld := GiProc;
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
          end;
          GrRemarkLine.Init;
          GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
          GrRemarkLine."No." := Format(GiProc);
          GrRemarkLine."Line No." := 10000;
          GrRemarkLine.Insert;
          GrRemarkLine."Process No." := GiProc;
          GrRemarkLine."Entry Date" := Today;
          GrRemarkLine."Entry Time" := Time;
          GrRemarkLine."Created by User No." := UpperCase(UserId);
          GrRemarkLine."From Period Date" := GdFrDat;
          GrRemarkLine."To Period Date" := GdToDat;
          GrRemarkLine."Function Code" := TgField054;
          GrRemarkLine."Function Description" := TgField055;
          GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
          if GtDestCompany <> '' then begin
            GrRemarkLine.Company := GtDestCompany;
          end else begin
            GrRemarkLine.Company := CompanyName;
          end;
          GrRemarkLine."Processed Process No." := GiProcOld;
          GrRemarkLine."Employee Filter" := GtFilterEmployee;
          GrRemarkLine."Department Filter" := GtFilterDepartment;
          GrRemarkLine."Division Filter" := GtFilterDivision;
          GrRemarkLine."Activity Filter" := GtFilterActivity;
          GrRemarkLine."Company Filter" := GtFilterComp;
          GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
          GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
          GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
          GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
          GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
          GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat.CreateInStream(IStream);
        DownloadFromStream(IStream,TgField011,'','',GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat.Close;

        Commit;

        GrEmployee.Reset;
        UserFilter;
        if GtFilterTestEmpl <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        GlobalFilterInit;
        Message(TgText028);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        #16..24
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GrPeriodEntry.Reset;
              GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.",GrEmployee."No.");
              GrPeriodEntry.SetRange(GrPeriodEntry."Process No.",GiProc);
              GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay",false);
              if GrPeriodEntry.Find('-') then begin
                repeat
                  if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                    if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                      if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                         (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                        LdDate := GrPeriodEntry."From Period Date";
                        if GrSetup2."PE/Enter Period Date + 1" then begin
                          LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date",1,false,false);
                        end;

                        //A
                        LiDay := Date2DMY(LdDate,1);
                        LtField := Format(LiDay);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtField + '.';

                        LiMonth := Date2DMY(LdDate,2);
                        LtField := Format(LiMonth);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + '.';

                        LiYear := Date2DMY(LdDate,3);
                        LtField := Format(LiYear);
                        while StrLen(LtField) < 2 do begin
                          LtField := '0' + LtField;
                        end;
                        LtRec := LtRec + LtField + ';';

                        //B C D E
                        LtRec := LtRec + ';;;;';

                        //F
                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                          LtRec := LtRec + GrEmployee."Employee No. - Payroll" + ';';
                        end else begin
                          LtRec := LtRec + GrEmployee."No." + ';';
                        end;

                        //G
                        if ((GrPeriodEntry."Pay Type" <> 'PROD') and
                           (GrPeriodEntry."Pay Type" <> 'UNPROD')) then begin
                          LtRec := LtRec + GrPeriodEntry."Pay Type" + ';';
                        end else begin
                          LtRec := LtRec + ';';
                        end;

                        LnDecimal := Round(GrPeriodEntry."Time Account Value",0.01,'=');
                        if LnDecimal <> 0 then begin
                          LnI := Round(LnDecimal,1);
                          if LnI = LnDecimal then begin
                            LtDec := Format(LnDecimal,7,0) + ',00';
                          end else begin
                            LnI := Round(LnDecimal*10,1);
                            if LnI = LnDecimal*10 then begin
                              LtDec := Format(LnDecimal,9,0) + '0';
                            end else begin
                              LtDec := Format(LnDecimal,10,0);
        #123..125
                        LcOutput := '';
                        for LiI := 1 to 10 do begin
                          LtByte := CopyStr(LtDec,LiI,1);
                          if LtByte <> '' then begin
                            LcOutput := Format(LcOutput + LtByte);
                          end;
                        end;

                        //H
                        if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                          if (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Hours) or
                             (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Minutes) or
                             (GrTimeAcc.Formatting = GrTimeAcc.Formatting::Unit) then begin
                            LtRec := LtRec + LcOutput + ';;;;;;';
                          end else begin
                            //I
                            if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Days then begin
                              LtRec := LtRec + ';' + LcOutput + ';;;;;';
                            end else begin
                              //K
                              if GrTimeAcc.Formatting = GrTimeAcc.Formatting::Currency then begin
                                LtRec := LtRec + ';;;' + LcOutput + ';;;';
                              end else begin
                              //L
                                LtRec := LtRec + ';;;;;;';
                              end;
                            end;
                          end;
                        end else begin
                          LtRec := LtRec + ';;;;;;';
                        end;

                        //N bis U
                        LtRec := LtRec + GrPeriodEntry."Department No." + ';;;;;;;;';

                        if ((GrPeriodEntry."Pay Type" = 'PROD') or
                           (GrPeriodEntry."Pay Type" = 'UNPROD')) then begin
                          if GrPeriodEntry."Pay Type" = 'PROD' then begin
                            LtRec := LtRec + ';;;;;;;;' + '1' + ';';
                          end else begin
                            LtRec := LtRec + ';;;;;;;;' + '2' + ';';
                          end;
                        end else begin
                          LtRec := LtRec + ';';
                        end;

        #193..195
                  end;
                until GrPeriodEntry.Next = 0;
              end;
        #149..157
        #159..167
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              repeat
                if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                     (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                      if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                        if GdDateOld = 0D then begin
                          GdDateOld := GdDate;
                          GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                          GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                        end else begin
                          if GrTimeAcc."Pay Type/Absent Day" <> GcTimeAccAbsOld then begin
                            LtRec := FillIndivNAPAExtFehlSatz;
                            if LtRec <> '' then begin
                              LxFilesendDat.Write(LtRec);
                            end;
                          end;
                        end;
                      end else begin
                        LtRec := FillIndivNAPAExtFehlSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat.Write(LtRec);
        #188..200
                    if GdDate = GrTimePlan."Current Date" then begin
                      if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivNAPAExtFehlHalb(1);
                            if LtRec <> '' then begin
                              LxFilesendDat.Write(LtRec);
                            end;
        #95..97
                      if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                        if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Pay Type/Absent Day half Day" <> '' then begin
                            GdDateOld := GdDate;
                            GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day half Day";
                            GbwoToDateOld := GrTimeAcc."Pay Int. / without Until-Date";
                            LtRec := FillIndivNAPAExtFehlHalb(2);
                            if LtRec <> '' then begin
                              LxFilesendDat.Write(LtRec);
                            end;
        #187..189
                    end;
        #201..206
                end;

                GdDate := GdDate + 1;
              until GdDate > GdToDat;

              LtRec := FillIndivNAPAExtFehlSatz;
              if LtRec <> '' then begin
                LxFilesendDat.Write(LtRec);
              end;
        #249..253
        #255..263
            LbLoop := false;
            if not GuStdServices.TvUserCheck(GrEmployee,false) then begin
              LbLoop := true;
            end;
            if not LbLoop then begin
              GwWindowMain.Update(1,GrEmployee."No.");
              GwWindowMain.Update(2,GrEmployee.Name);

              GdDate := GdFrDat;
              GoRegion := GrSetup."GE/State No.";
              if GrEmployee."State No." > 0 then begin
                GoRegion := GrEmployee."State No.";
              end;

              repeat
                GrCalendar.Reset;
                GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
                GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
                if GrCalendar.Find('-') then begin
                  if (GrCalendar."TA No. Public Holiday" <> '') and
                     (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                      LbFlag := true;
                      if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                        if GrTimePlan.Get(GrEmployee."No.",GdDate) then begin
                          if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                             (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                            GrTAGrLine.Reset;
                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                            if GrTAGrLine.Find('-') then begin
                              repeat
                                if GrTAGrLine."Time Account No." <> '' then begin
                                  if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                    LbFlag := false;
                                  end;
                                end;
                              until (LbFlag = false) or (GrTAGrLine.Next = 0);
                            end;
        #217..219
                      if LbFlag then begin
                        GdDateOld := GdDate;
                        GcTimeAccAbsOld := GrTimeAcc."Pay Type/Absent Day";
                        LtRec := FillIndivNAPAExtFeiSatz;
                        if LtRec <> '' then begin
                          LxFilesendDat.Write(LtRec);
        #231..235

                GdDate := GdDate + 1;
              until GdDate > GdToDat;
            end;
        #314..321
          if GrRemarkLine.FindLast then begin
        #323..368
        #370..375
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LdBegLastYear) (VariableCollection) on "FillVacCarFwd(PROCEDURE 7)".


        //Unsupported feature: Variable Insertion (Variable: LdEndLastYear) (VariableCollection) on "FillVacCarFwd(PROCEDURE 7)".



        //Unsupported feature: Code Modification on "FillVacCarFwd(PROCEDURE 7)".

        //procedure FillVacCarFwd();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillVacCarFwd

        GwWindowMain.Open(TgField001 + TgField002);
        GrEmployee.Reset;
        if GtFilterPayGroup <> '' then begin
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        end;
        if GrSetup2."GE/Vacation Year Control" = GrSetup2."GE/Vacation Year Control"::"Alternative Setup" then begin
          GrEmployee.SetFilter(GrEmployee."Employment Date",'<%1|%2',GrSetup2."GE/Begin altern. Vac. Year",0D);
          GrEmployee.SetFilter(GrEmployee."Leaving Date",'>%1|%2',GrSetup2."GE/Begin altern. Vac. Year",0D);
        end else begin
          GrEmployee.SetFilter(GrEmployee."Employment Date",'<%1|%2',GrSetup."GE/Begin of Current Year",0D);
          GrEmployee.SetFilter(GrEmployee."Leaving Date",'>%1|%2',GrSetup."GE/Begin of Current Year",0D);
        end;
        if GrEmployee.Find('-') then begin
          repeat
            GwWindowMain.Update(1,GrEmployee."No.");
            GwWindowMain.Update(2,GrEmployee.Name);
            GuStdServices.ReadYear(GrEmployee,LdBegActYear,LdEndActYear);
            FillVacEntry('810',GrEmployee."Std. Vac. Entitlem. Days");
            FillVacEntry('811',GrEmployee."Handic. Vac. Entitlem. Days");
            FillVacEntry('812',GrEmployee."Vacation Payed Days");
            FillVacEntry('813',GrEmployee."Spec. Vac.3 Entitlem. Days");
            FillVacEntry('814',GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y.");
            FillVacEntry('815',GrEmployee."Handic. Vac.1 Days Car. Fwd.");
            FillVacEntry('816',GrEmployee."Vacation Expired Days");
            FillVacEntry('817',GrEmployee."Vacation Add. Limited Days");
            FillVacEntry('820',GrEmployee."Standard Vac. Entitlement Hrs.");
            FillVacEntry('821',GrEmployee."Handic. Vac.1 Entitlement Hrs.");
            FillVacEntry('822',GrEmployee."Special Vac.2 Entitlement (H)");
            FillVacEntry('823',GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)");
            FillVacEntry('824',GrEmployee."Handic. Vac.1 Hours Car. Fwd.");
            FillVacEntry('825',GrEmployee."Spec. Vac.2 Hours Car. Fwd.");
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := GrEmployee."Rem. Vac. Days planned";
            GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := GrEmployee."Rem. Vac. Hrs. Planned";
            GrEmployee."Vacation Payed Days" := 0;
            GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
            GrEmployee."Vacation Expired Days" := 0;
            GrEmployee."Vacation Add. Limited Days" := 0;
            if (GrSetup2."GE/Vaca.Car.Fwd.Pr.Y. Inactive" = true) or
               (GrEmployee."Vaca.Car.Fwd.Prev.Y. Inactive" = true) then begin
              GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
              GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := 0;
            end;
            if GrSetup2."PE/Vac-Entitlem. init. Leaving" then begin
              if GrEmployee."Leaving Date" <> 0D then begin
                case GrSetup2."GE/Vacation Year Control" of
                  GrSetup2."GE/Vacation Year Control"::" ":
                    begin
                      if GrEmployee."Leaving Date" < GrSetup."GE/Begin of Current Year" then begin
                        GrEmployee."Std. Vac. Entitlem. Days" := 0;
                        GrEmployee."Handic. Vac. Entitlem. Days" := 0;
                        GrEmployee."Vacation Payed Days" := 0;
                        GrEmployee."Spec. Vac.3 Entitlem. Days" := 0;
                        GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
                        GrEmployee."Vacation Payed Days" := 0;
                        GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                        GrEmployee."Vacation Expired Days" := 0;
                        GrEmployee."Vacation Add. Limited Days" := 0;
                        GrEmployee."Standard Vac. Entitlement Hrs." := 0;
                        GrEmployee."Handic. Vac.1 Entitlement Hrs." := 0;
                        GrEmployee."Special Vac.2 Entitlement (H)" := 0;
                        GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := 0;
                        GrEmployee."Handic. Vac.1 Hours Car. Fwd." := 0;
                        GrEmployee."Spec. Vac.2 Hours Car. Fwd." := 0;
                        GrEmployee.Modify;
                      end;
                    end;
                  GrSetup2."GE/Vacation Year Control"::"Alternative Setup":
                    begin
                      if GrEmployee."Leaving Date" < GrSetup2."GE/Begin altern. Vac. Year" then begin
                        GrEmployee."Std. Vac. Entitlem. Days" := 0;
                        GrEmployee."Handic. Vac. Entitlem. Days" := 0;
                        GrEmployee."Vacation Payed Days" := 0;
                        GrEmployee."Spec. Vac.3 Entitlem. Days" := 0;
                        GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
                        GrEmployee."Vacation Payed Days" := 0;
                        GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                        GrEmployee."Vacation Expired Days" := 0;
                        GrEmployee."Vacation Add. Limited Days" := 0;
                        GrEmployee."Standard Vac. Entitlement Hrs." := 0;
                        GrEmployee."Handic. Vac.1 Entitlement Hrs." := 0;
                        GrEmployee."Special Vac.2 Entitlement (H)" := 0;
                        GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := 0;
                        GrEmployee."Handic. Vac.1 Hours Car. Fwd." := 0;
                        GrEmployee."Spec. Vac.2 Hours Car. Fwd." := 0;
                        GrEmployee.Modify;
                      end;
                    end;
                  end;
              end;
            end;
            GrSetup2.Get('1');
            LbTarifVac := false;
            LbCompanyVac := false;
            if (GrSetup2."GE/From Age 1" > 0) or
               (GrSetup2."GE/Until Age 1" > 0) or
               (GrSetup2."GE/Standard Vacation 1" > 0) or
               (GrSetup2."GE/From Age 2" > 0) or
               (GrSetup2."GE/Until Age 2" > 0) or
               (GrSetup2."GE/Standard Vacation 2" > 0) or
               (GrSetup2."GE/From Age 3" > 0) or
               (GrSetup2."GE/Until Age 3" > 0) or
               (GrSetup2."GE/Standard Vacation 3" > 0) or
               (GrSetup2."GE/From Age 4" > 0) or
               (GrSetup2."GE/Until Age 4" > 0) or
               (GrSetup2."GE/Standard Vacation 4" > 0) or
               (GrSetup2."GE/From Age 5" > 0) or
               (GrSetup2."GE/Until Age 5" > 0) or
               (GrSetup2."GE/Standard Vacation 5" > 0) then begin
              LbTarifVac := true;
            end;
            if (GrSetup2."GE/From Belonging to Comp. 1" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 1" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 1" > 0) or
               (GrSetup2."GE/From Belonging to Comp. 2" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 2" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 2" > 0) or
               (GrSetup2."GE/From Belonging to Comp. 3" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 3" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 3" > 0) or
               (GrSetup2."GE/From Belonging to Comp. 4" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 4" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 4" > 0) or
               (GrSetup2."GE/From Belonging to Comp. 5" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 5" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 5" > 0) or
               (GrSetup2."GE/From Belonging to Comp. 6" > 0) or
               (GrSetup2."GE/Until Belonging to Comp. 6" > 0) or
               (GrSetup2."GE/Agreed Vacation Comp. 6" > 0) then begin
              LbCompanyVac := true;
            end;
            if (LbTarifVac = true) and (LbCompanyVac = true) then begin
              LiTarifVacYears := 0;
              LiCompanyVacYears := 0;
              LiYears := -2;
              LdDate := GdToDat + 1;
              if (GrEmployee."Date of Birth" <> 0D) and (GrEmployee."Date of Birth" < LdDate) then begin
                LiYear := Date2DMY(LdDate,3);
                LiMonth := Date2DMY(LdDate,2);
                LiDay := Date2DMY(LdDate,1);
                if (LiMonth = 2) and (LiDay = 29) then begin
                  LiDay := 28;
                end;
                repeat
                  LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                  LiYears := LiYears + 1;
                  LiYear := LiYear - 1;
                until LdDate < GrEmployee."Date of Birth";
                LiTarifVacYears := LiYears;
              end;
              LiYears := -2;
              LdDate := GdToDat + 1;
              if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" < LdDate) then begin
                LiYear := Date2DMY(LdDate,3);
                LiMonth := Date2DMY(LdDate,2);
                LiDay := Date2DMY(LdDate,1);
                if (LiMonth = 2) and (LiDay = 29) then begin
                  LiDay := 28;
                end;
                repeat
                  LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                  LiYears := LiYears + 1;
                  LiYear := LiYear - 1;
                until LdDate < GrEmployee."Employment Date";
                LiCompanyVacYears := LiYears;
              end;
              if (LiTarifVacYears > 0) or (LiCompanyVacYears > 0) then begin
                GrSetup2.Reset;
                if GrSetup2.Find('-') then begin
                  repeat
                    if (GrSetup2."GE/From Age 1" > 0) and
                       (GrSetup2."GE/Until Age 1" > 0) and
                       (GrSetup2."GE/Standard Vacation 1" > 0) then begin
                      if (LiTarifVacYears >= GrSetup2."GE/From Age 1") and
                         (LiTarifVacYears <= GrSetup2."GE/Until Age 1") then begin
                        if (LiCompanyVacYears >= GrSetup2."GE/From Belonging to Comp. 1") and
                           (LiCompanyVacYears <= GrSetup2."GE/Until Belonging to Comp. 1") then begin
                          GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 1";
                        end;
                      end;
                    end;
                  until GrSetup2.Next = 0;
                end;
                GrSetup2.Get('1');
              end;
            end;
            if (LbTarifVac = true) and (LbCompanyVac = false) then begin
              LiYears := -2;
              LdDate := GdToDat + 1;
              if (GrEmployee."Date of Birth" <> 0D) and (GrEmployee."Date of Birth" < LdDate) then begin
                LiYear := Date2DMY(LdDate,3);
                LiMonth := Date2DMY(LdDate,2);
                LiDay := Date2DMY(LdDate,1);
                if (LiMonth = 2) and (LiDay = 29) then begin
                  LiDay := 28;
                end;
                repeat
                  LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                  LiYears := LiYears + 1;
                  LiYear := LiYear - 1;
                until LdDate < GrEmployee."Date of Birth";
                if LiYears > 0 then begin
                  if (GrSetup2."GE/From Age 1" > 0) and
                     (GrSetup2."GE/Until Age 1" > 0) and
                     (GrSetup2."GE/Standard Vacation 1" > 0) then begin
                    if (LiYears >= GrSetup2."GE/From Age 1") and
                       (LiYears <= GrSetup2."GE/Until Age 1") then begin
                      GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 1";
                    end;
                  end;
                  if (GrSetup2."GE/From Age 2" > 0) and
                     (GrSetup2."GE/Until Age 2" > 0) and
                     (GrSetup2."GE/Standard Vacation 2" > 0) then begin
                    if (LiYears >= GrSetup2."GE/From Age 2") and
                       (LiYears <= GrSetup2."GE/Until Age 2") then begin
                      GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 2";
                    end;
                  end;
                  if (GrSetup2."GE/From Age 3" > 0) and
                     (GrSetup2."GE/Until Age 3" > 0) and
                     (GrSetup2."GE/Standard Vacation 3" > 0) then begin
                    if (LiYears >= GrSetup2."GE/From Age 3") and
                       (LiYears <= GrSetup2."GE/Until Age 3") then begin
                      GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 3";
                    end;
                  end;
                  if (GrSetup2."GE/From Age 4" > 0) and
                     (GrSetup2."GE/Until Age 4" > 0) and
                     (GrSetup2."GE/Standard Vacation 4" > 0) then begin
                    if (LiYears >= GrSetup2."GE/From Age 4") and
                       (LiYears <= GrSetup2."GE/Until Age 4") then begin
                      GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 4";
                    end;
                  end;
                  if (GrSetup2."GE/From Age 5" > 0) and
                     (GrSetup2."GE/Until Age 5" > 0) and
                     (GrSetup2."GE/Standard Vacation 5" > 0) then begin
                    if (LiYears >= GrSetup2."GE/From Age 5") and
                       (LiYears <= GrSetup2."GE/Until Age 5") then begin
                      GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 5";
                    end;
                  end;
                end;
              end;
            end;
            if (LbTarifVac = false) and (LbCompanyVac = true) then begin
              LiYears := -2;
              LdDate := GdToDat + 1;
              if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" < LdDate) then begin
                LiYear := Date2DMY(LdDate,3);
                LiMonth := Date2DMY(LdDate,2);
                LiDay := Date2DMY(LdDate,1);
                if (LiMonth = 2) and (LiDay = 29) then begin
                  LiDay := 28;
                end;
                repeat
                  LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                  LiYears := LiYears + 1;
                  LiYear := LiYear - 1;
                until LdDate < GrEmployee."Employment Date";
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 1") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 1") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 1";
                end;
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 2") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 2") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 2";
                end;
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 3") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 3") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 3";
                end;
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 4") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 4") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 4";
                end;
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 5") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 5") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 5";
                end;
                if (LiYears >= GrSetup2."GE/From Belonging to Comp. 6") and
                   (LiYears <= GrSetup2."GE/Until Belonging to Comp. 6") then begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 6";
                end;
              end;
            end;
            GrEmployee.Modify;
          until GrEmployee.Next = 0;
        end;
        GwWindowMain.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
          LdBegLastYear := GuStdServices.TvGoYear(GrSetup2."GE/Begin altern. Vac. Year",-1,true,false);
          LdEndLastYear := GuStdServices.TvGoYear(LdBegLastYear,1,false,false) - 1;
          GrEmployee.SetFilter(GrEmployee."Leaving Date",'>=%1&<=%2',LdBegLastYear,LdEndLastYear);
        end else begin
          LdBegLastYear := GuStdServices.TvGoYear(GrSetup."GE/Begin of Current Year",-1,true,false);
          LdEndLastYear := GuStdServices.TvGoYear(LdBegLastYear,1,false,false) - 1;
          GrEmployee.SetFilter(GrEmployee."Leaving Date",'>=%1&<=%2',LdBegLastYear,LdEndLastYear);
        #14..18
        #20..33
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
            GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := 0;
        #36..39
        #288..290

        GrEmployee.Reset;
        if GtFilterPayGroup <> '' then begin
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        end;
        if GrSetup2."GE/Vacation Year Control" = GrSetup2."GE/Vacation Year Control"::"Alternative Setup" then begin
        #9..36
            if GrSetup."GE/Handic. Rem. Vacation" then begin
              if (GrSetup2."GE/Handic.Car.Fwd.Pr.Y. Active" = true) or
                 (GrEmployee."Handic.Car.Fwd.Prev.Y. Active" = true) then begin
                GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
                GrEmployee."Rem. Handic. Vac. Days planned" := GrEmployee."Handic. Vac. Entitlem. Days" +
                  GrEmployee."Handic. Vac.1 Days Car. Fwd." - GrEmployee."Handic. Vac. 1 Days planned";
                GrEmployee."Handic. Vac.1 Days Car. Fwd." := GrEmployee."Rem. Handic. Vac. Days planned";
              end else begin
                GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
              end;
            end else begin
              GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
            end;
            GrEmployee."Vacation Expired Days" := 0;
            GrEmployee."Vacation Add. Limited Days" := 0;
        #40..56
                        if GrSetup."GE/Handic. Rem. Vacation" then begin
                          if (GrSetup2."GE/Handic.Car.Fwd.Pr.Y. Active" = true) or
                             (GrEmployee."Handic.Car.Fwd.Prev.Y. Active" = true) then begin
                            GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
                            GrEmployee."Rem. Handic. Vac. Days planned" := GrEmployee."Handic. Vac. Entitlem. Days" +
                              GrEmployee."Handic. Vac.1 Days Car. Fwd." - GrEmployee."Handic. Vac. 1 Days planned";
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." := GrEmployee."Rem. Handic. Vac. Days planned";
                          end else begin
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                          end;
                        end else begin
                          GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                        end;
        #58..77
                        if GrSetup."GE/Handic. Rem. Vacation" then begin
                          if (GrSetup2."GE/Handic.Car.Fwd.Pr.Y. Active" = true) or
                             (GrEmployee."Handic.Car.Fwd.Prev.Y. Active" = true) then begin
                            GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
                            GrEmployee."Rem. Handic. Vac. Days planned" := GrEmployee."Handic. Vac. Entitlem. Days" +
                              GrEmployee."Handic. Vac.1 Days Car. Fwd." - GrEmployee."Handic. Vac. 1 Days planned";
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." := GrEmployee."Rem. Handic. Vac. Days planned";
                          end else begin
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                          end;
                        end else begin
                          GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                        end;
        #79..291
        */
        //end;


        //Unsupported feature: Code Modification on "FillVacCarFwdEmpl(PROCEDURE 45)".

        //procedure FillVacCarFwdEmpl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillVacCarFwdEmpl

        GwWindowMain.Open(TgField001 + TgField002);
        #4..32
              GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := GrEmployee."Rem. Vac. Days planned";
              GrEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := GrEmployee."Rem. Vac. Hrs. Planned";
              GrEmployee."Vacation Payed Days" := 0;
              GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
              GrEmployee."Vacation Expired Days" := 0;
              GrEmployee."Vacation Add. Limited Days" := 0;
              if (GrSetup2."GE/Vaca.Car.Fwd.Pr.Y. Inactive" = true) or
        #40..52
                          GrEmployee."Spec. Vac.3 Entitlem. Days" := 0;
                          GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
                          GrEmployee."Vacation Payed Days" := 0;
                          GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                          GrEmployee."Vacation Expired Days" := 0;
                          GrEmployee."Vacation Add. Limited Days" := 0;
                          GrEmployee."Standard Vac. Entitlement Hrs." := 0;
        #60..214
          until GrEmployee.Next = 0;
        end;
        GwWindowMain.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..35
              if GrSetup."GE/Handic. Rem. Vacation" then begin
                if (GrSetup2."GE/Handic.Car.Fwd.Pr.Y. Active" = true) or
                   (GrEmployee."Handic.Car.Fwd.Prev.Y. Active" = true) then begin
                  GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
                  GrEmployee."Rem. Handic. Vac. Days planned" := GrEmployee."Handic. Vac. Entitlem. Days" +
                    GrEmployee."Handic. Vac.1 Days Car. Fwd." - GrEmployee."Handic. Vac. 1 Days planned";
                  GrEmployee."Handic. Vac.1 Days Car. Fwd." := GrEmployee."Rem. Handic. Vac. Days planned";
                end else begin
                  GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                end;
              end else begin
                GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
              end;
        #37..55
                          if GrSetup."GE/Handic. Rem. Vacation" then begin
                            if (GrSetup2."GE/Handic.Car.Fwd.Pr.Y. Active" = true) or
                               (GrEmployee."Handic.Car.Fwd.Prev.Y. Active" = true) then begin
                              GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
                              GrEmployee."Rem. Handic. Vac. Days planned" := GrEmployee."Handic. Vac. Entitlem. Days" +
                                GrEmployee."Handic. Vac.1 Days Car. Fwd." - GrEmployee."Handic. Vac. 1 Days planned";
                              GrEmployee."Handic. Vac.1 Days Car. Fwd." := GrEmployee."Rem. Handic. Vac. Days planned";
                            end else begin
                              GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                            end;
                          end else begin
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." := 0;
                          end;
        #57..217
        */
        //end;


        //Unsupported feature: Code Modification on "FillVacLost(PROCEDURE 1140005)".

        //procedure FillVacLost();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillVacLost

        GwWindowMain.Open(TgField001 + TgField002);
        #4..32
                  GrTimeEntry.SetRange(GrTimeEntry."Department No.",GrEmployee."Department No.");
                  GrTimeEntry.SetRange(GrTimeEntry."Time Account No.",LcTimeAcc);
                  if GrTimeEntry.Find('-') then begin
                    repeat
                      GrTimeEntry.DeleteAll;
                    until GrTimeEntry.Next = 0;
                  end;
                  if GrEmployee."Vacation Expired Days" <> 0 then begin
                    GrTimeEntry.Reset;
        #42..119
          until GrEmployee.Next = 0;
        end;
        GwWindowMain.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..35
                    GrTimeEntry.DeleteAll;
        #39..122
        */
        //end;


        //Unsupported feature: Code Modification on "FillRemVacEmpl(PROCEDURE 68)".

        //procedure FillRemVacEmpl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //FillRemVacEmpl

        GuStdServices.ReadYear(GrEmployee,LdBegActYear,LdEndActYear);
        GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter",LdBegActYear,Today);
        GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter",LdBegActYear,LdEndActYear);
        if not GrSetup."GE/Separated Handic. Vac." then begin
          GrEmployee.CalcFields(GrEmployee."Standard Vac. Days taken");
          GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days taken");
        #9..15
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
            GrEmployee."Handic. Vac.1 Days Car. Fwd." +
            GrEmployee."Vacation Expired Days" +
            GrEmployee."Vacation Add. Limited Days" -
            GrEmployee."Standard Vac. Days taken" -
            GrEmployee."Handic. Vac. 1 Days taken" -
            GrEmployee."Special Vac. 2 Days taken" -
            GrEmployee."Special Vac. 3 Days taken";
          GrEmployee.CalcFields(GrEmployee."Standard Vac. Days planned");
          GrEmployee.CalcFields(GrEmployee."Handic. Vac. 1 Days planned");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 2 Days planned");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 3 Days planned");
          GrEmployee."Rem. Vac. Days planned" := GrEmployee."Std. Vac. Entitlem. Days" +
            GrEmployee."Handic. Vac. Entitlem. Days" +
            GrEmployee."Vacation Payed Days" +
            GrEmployee."Spec. Vac.3 Entitlem. Days" +
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
            GrEmployee."Handic. Vac.1 Days Car. Fwd." +
            GrEmployee."Vacation Expired Days" +
            GrEmployee."Vacation Add. Limited Days" -
            GrEmployee."Standard Vac. Days planned" -
            GrEmployee."Handic. Vac. 1 Days planned" -
        #38..56
            GrEmployee."Spec. Vac.2 Hours Car. Fwd." -
            GrEmployee."Standard Vac. Hours plan.";
        end else begin
          GrEmployee.CalcFields(GrEmployee."Standard Vac. Days taken");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 2 Days taken");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 3 Days taken");
        #63..65
            GrEmployee."Spec. Vac.3 Entitlem. Days" +
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
            GrEmployee."Vacation Expired Days" +
            GrEmployee."Vacation Add. Limited Days" -
            GrEmployee."Standard Vac. Days taken" -
            GrEmployee."Special Vac. 2 Days taken" -
            GrEmployee."Special Vac. 3 Days taken";
          GrEmployee.CalcFields(GrEmployee."Standard Vac. Days planned");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 2 Days planned");
          GrEmployee.CalcFields(GrEmployee."Special Vac. 3 Days planned");
          GrEmployee."Rem. Vac. Days planned" := GrEmployee."Std. Vac. Entitlem. Days" +
            GrEmployee."Vacation Payed Days" +
            GrEmployee."Spec. Vac.3 Entitlem. Days" +
            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
            GrEmployee."Vacation Expired Days" +
            GrEmployee."Vacation Add. Limited Days" -
            GrEmployee."Standard Vac. Days planned" -
            GrEmployee."Special Vac. 2 Days planned" -
        #84..108
            GrEmployee."Handic. Vac. 1 Days planned";
        end;
        GrEmployee.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter",LdBegActYear,Today);
        #6..18
            GrEmployee."Adaptation Vacation Days" +
        #19..23
          GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter",LdBegActYear,LdEndActYear);
          GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter",LdBegActYear,LdEndActYear);
        #24..27
          GrEmployee.CalcFields(GrEmployee."Adaptation Vacation Days");
        #28..34
            GrEmployee."Adaptation Vacation Days" +
        #35..59
          GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter",LdBegActYear,Today);
          GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter",LdBegActYear,Today);
        #60..68
            GrEmployee."Adaptation Vacation Days" +
        #69..72
          GrEmployee.SetRange(GrEmployee."Vacation Taken - Filter",LdBegActYear,LdEndActYear);
          GrEmployee.SetRange(GrEmployee."Vacation Planned - Filter",LdBegActYear,LdEndActYear);
        #73..80
            GrEmployee."Adaptation Vacation Days" +
        #81..111
        */
        //end;


        //Unsupported feature: Code Modification on "PeriodEnd(PROCEDURE 9)".

        //procedure PeriodEnd();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //PeriodEnd

        LbExit := false;
        #4..177
          GrRemarkLine.Reset;
          GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
          GrRemarkLine.SetRange(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          if GrRemarkLine.Find('+') then begin
            GiProc := GrRemarkLine."Process No." + 1;
          end else begin
            GiProc := 1;
        #185..215
          GrRemarkLine.Modify;
          Message(TgText005);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..180
          if GrRemarkLine.FindLast then begin
        #182..218
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiRolling) (VariableCollection) on "PlanContAll(PROCEDURE 5)".



        //Unsupported feature: Code Modification on "PlanContAll(PROCEDURE 5)".

        //procedure PlanContAll();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //PlanContAll

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Autom. Plan Cont. Inactive",false);
        if GtFilterPayGroup <> '' then begin
          GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
        end;
        GlobalFilter;
        if not GrEmployee.Find('-') then begin
          exit;
        end;
        #12..82
                LdToDate2 := LdToDate2 + 1;
            until LbExit = true;

            LcTimeObj := GrEmployee."Time Object No.";
            if GrTimeObj.Get(LcTimeObj) then begin
              if GrTimeObj."Day Cycle" > 0 then begin
        #89..167
                         (GrEmployee."Day Object on Pub. Holidays" <> '') then begin
                        GrTimePlan."Day Object No. - Planned" := GrEmployee."Day Object on Pub. Holidays";
                        GrTimePlan."Alternative No." := '';
                      end;
                    end;
                    GrCalendar.Reset;
        #174..215
                GwWindowContinuation.Close();
              end;
            end;
            Commit;
          end;
        until GrEmployee.Next = 0;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8

        #9..85
            if (GrEmployee."From Week Plan Cont. rolling" > 0) and (GrEmployee."From Week Plan Cont. rolling" <= 12) then begin
              LiRolling := (GrEmployee."From Week Plan Cont. rolling" - 1) * 7;
              if LiRolling > 0 then begin
                LdOffset := LdOffset - LiRolling;
              end;
            end;

        #86..170
                        GrTimePlan.Modify(true);
        #171..218
          end;
        until GrEmployee.Next = 0;
        */
        //end;


        //Unsupported feature: Code Modification on "SpecContAll(PROCEDURE 60)".

        //procedure SpecContAll();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //SpecContAll

        GrEmployee.Reset;
        #4..237
              until LbExit = true;
              GwWindowContinuation.Close();
            end;
            Commit;
          end;
        until GrEmployee.Next = 0;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..240
          end;
        until GrEmployee.Next = 0;
        */
        //end;


        //Unsupported feature: Code Modification on "DeleteTimeGrid(PROCEDURE 3)".

        //procedure DeleteTimeGrid();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //DeleteTimeGrid

        GwWindowMain.Open(TgField001 + TgField002);
        #4..11

        GvTimeGrid.Reset;
        if GvTimeGrid.Find('-') then begin
          repeat
            GvTimeGrid.DeleteAll;
          until GvTimeGrid.Next = 0;
        end;
        repeat
          GrTimePlan.Reset;
        #21..57
              GrTimeGrid1.Reset;
              GrTimeGrid1.SetRange(GrTimeGrid1."No.",GrTimeGrid."No.");
              if GrTimeGrid1.Find('-') then begin
                repeat
                  GrTimeGrid1.DeleteAll;
                until GrTimeGrid1.Next = 0;
              end;
              GrTGridLine.Reset;
              GrTGridLine.SetRange(GrTGridLine."Time Grid No.",GrTimeGrid."No.");
              if GrTGridLine.Find('-') then begin
                repeat
                  GrTGridLine.DeleteAll;
                until GrTGridLine.Next = 0;
              end;
            end;
          until GrTimeGrid.Next = 0;
        #74..80
            GrTimeGrid1.Reset;
            GrTimeGrid1.SetRange(GrTimeGrid1."No.",GrTimeGrid."No.");
            if GrTimeGrid1.Find('-') then begin
              repeat
                GrTimeGrid1.DeleteAll;
              until GrTimeGrid1.Next = 0;
            end;
            GrTGridLine.Reset;
            GrTGridLine.SetRange(GrTGridLine."Time Grid No.",GrTimeGrid."No.");
            if GrTGridLine.Find('-') then begin
              repeat
                GrTGridLine.DeleteAll;
              until GrTGridLine.Next = 0;
            end;
          until GrTimeGrid.Next = 0;
        end;
        GwWindowMain.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
          GvTimeGrid.DeleteAll;
        #18..60
                GrTimeGrid1.DeleteAll;
        #64..67
                GrTGridLine.DeleteAll;
        #71..83
              GrTimeGrid1.DeleteAll;
        #87..90
              GrTGridLine.DeleteAll;
        #94..97
        */
        //end;


        //Unsupported feature: Code Modification on "CaseProg1(PROCEDURE 134)".

        //procedure CaseProg1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CaseProg1

        GvCASE.Reset;
        if GvCASE.Find('-') then begin
          repeat
            GvCASE.DeleteAll;
          until GvCASE.Next = 0;
        end;

        GrCASE.Reset;
        #11..22
            end;
          until GrCASE.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          GvCASE.DeleteAll;
        #8..25
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LnTarifVac) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnHandVac) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnSpecVac2) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnSpecVac3) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnTarifVacCar) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnHandVacCar) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnSpecVac2Car) (VariableCollection) on "CaseThen3(PROCEDURE 125)".


        //Unsupported feature: Variable Insertion (Variable: LnSpecVac3Car) (VariableCollection) on "CaseThen3(PROCEDURE 125)".



        //Unsupported feature: Code Modification on "CaseThen3(PROCEDURE 125)".

        //procedure CaseThen3();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CaseThen3

        if (PcTimeAcc1 <> '') then begin
          if (GvTimeAcc.Get(PcTimeAcc1)) then begin
            case PoAssign of
              PoAssign::gleich:
                begin
                  if GrCASE."Then Individual Function" > 0 then begin
                    LnVal := CaseIndividual;
                    if LnVal > 0 then begin
                      GvTimeAcc.Get(PcTimeAcc1);
                      GvTimeAcc.Value := LnVal;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end else begin
                    if (PcTimeAcc2 <> '') then begin
                      if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                        if not GuStdServices.CalculateSpecialTimeAccounts(GrEmployee."No.",PcTimeAcc2,GdFrDat,GdToDat,LnVal) then begin
                          LnVal := GvTimeAcc.Value;
                        end;
                        GvTimeAcc.Get(PcTimeAcc1);
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    end else begin
                      if PcAlgo <> '' then begin
                        LnVal := CaseThen2(PcAlgo);
                        GvTimeAcc.Get(PcTimeAcc1);
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end else begin
                        GvTimeAcc.Get(PcTimeAcc1);
                        GvTimeAcc.Value := PnConstant;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    end;
                  end;
                end;
              PoAssign::plus:
                begin
                  if (PcTimeAcc2 <> '') then begin
                    if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                      if not GuStdServices.CalculateSpecialTimeAccounts(GrEmployee."No.",PcTimeAcc2,GdFrDat,GdToDat,LnVal) then begin
                        LnVal := GvTimeAcc.Value;
                      end;
                      GvTimeAcc.Get(PcTimeAcc1);
                      GvTimeAcc.Value := GvTimeAcc.Value + LnVal;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end else begin
                    if PcAlgo <> '' then begin
                      LnVal := CaseThen2(PcAlgo);
                      GvTimeAcc.Get(PcTimeAcc1);
                      GvTimeAcc.Value := GvTimeAcc.Value + LnVal;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end else begin
                      GvTimeAcc.Value := GvTimeAcc.Value + PnConstant;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end;
                end;
              PoAssign::minus:
                begin
                  if (PcTimeAcc2 <> '') then begin
                    if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                      if not GuStdServices.CalculateSpecialTimeAccounts(GrEmployee."No.",PcTimeAcc2,GdFrDat,GdToDat,LnVal) then begin
                        LnVal := GvTimeAcc.Value;
                      end;
                      GvTimeAcc.Get(PcTimeAcc1);
                      GvTimeAcc.Value := GvTimeAcc.Value - LnVal;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end else begin
                    if PcAlgo <> '' then begin
                      LnVal := CaseThen2(PcAlgo);
                      GvTimeAcc.Get(PcTimeAcc1);
                      GvTimeAcc.Value := GvTimeAcc.Value - LnVal;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end else begin
                      GvTimeAcc.Value := GvTimeAcc.Value - PnConstant;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end;
                end;
              PoAssign::"rund.1/0.5/0.25/0.24":
                begin
                  case PnConstant of
                    1:
                      begin
                        GvTimeAcc.Value := Round((GvTimeAcc.Value / 60),PnConstant,'=') * 60;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    0.5:
                      begin
                        LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        LtVal := Format(LnVal);
                        LtHours := '';
                        LtMinutes := '';
                        LbMinuteComma := false;
                        LbMinutePoint := false;
                        for LiI := 1 to StrLen(LtVal) do begin
                          LtByte := CopyStr(LtVal,LiI,1);
                          if (LtByte = '.') or (LtByte = ',') then begin
                            if (LtByte = '.') then begin
                              LbMinutePoint := true;
                            end;
                            if (LtByte = ',') then begin
                              LbMinuteComma := true;
                            end;
                          end else begin
                            if (not LbMinutePoint) and (not LbMinuteComma) then begin
                              LtHours := LtHours + LtByte;
                            end;
                          end;
                        end;
                        Evaluate(LnHours,LtHours);
                        LnMinutes := LnVal - LnHours;
                        if (LnMinutes > 0) and (LnMinutes < 0.25) then begin
                          LnMinutes := 0;
                        end;
                        if (LnMinutes >= 0.25) and (LnMinutes < 0.75) then begin
                          LnMinutes := 0.5;
                        end;
                        if LnMinutes >= 0.75  then begin
                          LnMinutes := 1;
                        end;
                        LnVal := LnHours + LnMinutes;
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        GvTimeAcc.Value := LnVal * 60;
                        GvTimeAcc.Modify;
                      end;
                    0.25:
                      begin
                        LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        LtVal := Format(LnVal);
                        LtHours := '';
                        LtMinutes := '';
                        LbMinuteComma := false;
                        LbMinutePoint := false;
                        for LiI := 1 to StrLen(LtVal) do begin
                          LtByte := CopyStr(LtVal,LiI,1);
                          if (LtByte = '.') or (LtByte = ',') then begin
                            if (LtByte = '.') then begin
                              LbMinutePoint := true;
                            end;
                            if (LtByte = ',') then begin
                              LbMinuteComma := true;
                            end;
                          end else begin
                            if (not LbMinutePoint) and (not LbMinuteComma) then begin
                              LtHours := LtHours + LtByte;
                            end;
                          end;
                        end;
                        Evaluate(LnHours,LtHours);
                        LnMinutes := LnVal - LnHours;
                        if (LnMinutes > 0) and (LnMinutes <= 0.125) then begin
                          LnMinutes := 0;
                        end;
                        if (LnMinutes > 0.125) and (LnMinutes <= 0.375) then begin
                          LnMinutes := 0.25;
                        end;
                        if (LnMinutes > 0.375) and (LnMinutes <= 0.625) then begin
                          LnMinutes := 0.5;
                        end;
                        if (LnMinutes > 0.625) and (LnMinutes <= 0.875) then begin
                          LnMinutes := 0.75;
                        end;
                        if LnMinutes > 0.875  then begin
                          LnMinutes := 1;
                        end;
                        LnVal := LnHours + LnMinutes;
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        GvTimeAcc.Value := LnVal * 60;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    0.24:
                      begin
                        LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        LtVal := Format(LnVal);
                        LtHours := '';
                        LtMinutes := '';
                        LbMinuteComma := false;
                        LbMinutePoint := false;
                        for LiI := 1 to StrLen(LtVal) do begin
                          LtByte := CopyStr(LtVal,LiI,1);
                          if (LtByte = '.') or (LtByte = ',') then begin
                            if (LtByte = '.') then begin
                              LbMinutePoint := true;
                            end;
                            if (LtByte = ',') then begin
                              LbMinuteComma := true;
                            end;
                          end else begin
                            if (not LbMinutePoint) and (not LbMinuteComma) then begin
                              LtHours := LtHours + LtByte;
                            end;
                          end;
                        end;
                        Evaluate(LnHours,LtHours);
                        LnMinutes := LnVal - LnHours;
                        if (LnMinutes > 0) and (LnMinutes < 0.25) then begin
                          LnMinutes := 0;
                        end;
                        if (LnMinutes >= 0.25) and (LnMinutes < 0.5) then begin
                          LnMinutes := 0.25;
                        end;
                        if (LnMinutes >= 0.5) and (LnMinutes < 0.75) then begin
                          LnMinutes := 0.5;
                        end;
                        if (LnMinutes >= 0.75) and (LnMinutes < 1) then begin
                          LnMinutes := 0.75;
                        end;
                        if LnMinutes >= 1 then begin
                          LnMinutes := 1;
                        end;
                        LnVal := LnHours + LnMinutes;
                        if GvTimeAcc.Value < 0 then begin
                          LnVal := LnVal * (-1);
                        end;
                        GvTimeAcc.Value := LnVal * 60;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                  end;
                end;
              PoAssign::"RU.Tg":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnVal := GuStdServices.CalculateRemVac(GrEmployee."No.",LdToDat);
                  if GrSetup2."PE/Vac-Rem. EoYear Next Year" then begin
                    if LdToDat >= GrSetup."GE/End of Current Year" then begin
                      GvEmployee.Reset;
                      if GvEmployee.Find('-') then begin
                        repeat
                          GvEmployee.DeleteAll;
                        until GvEmployee.Next = 0;
                      end;
                      GvEmployee.Copy(GrEmployee);
                      GvEmployee.Insert;
                      GvEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := GvEmployee."Rem. Vac. Days planned";
                      GvEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := GvEmployee."Rem. Vac. Hrs. Planned";
                      GvEmployee."Vacation Add. Limited Days" := 0;
                      if (GrSetup2."GE/Vaca.Car.Fwd.Pr.Y. Inactive" = true) or
                         (GvEmployee."Vaca.Car.Fwd.Prev.Y. Inactive" = true) then begin
                        GvEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := 0;
                        GvEmployee."Std. Vac.Car.Fwd.Prev.Y.(H)" := 0;
                        GvEmployee."Vacation Add. Limited Days" := 0;
                      end;
                      LbTarifVac := false;
                      LbCompanyVac := false;
                      if (GrSetup2."GE/From Age 1" > 0) or
                         (GrSetup2."GE/Until Age 1" > 0) or
                         (GrSetup2."GE/Standard Vacation 1" > 0) or
                         (GrSetup2."GE/From Age 2" > 0) or
                         (GrSetup2."GE/Until Age 2" > 0) or
                         (GrSetup2."GE/Standard Vacation 2" > 0) or
                         (GrSetup2."GE/From Age 3" > 0) or
                         (GrSetup2."GE/Until Age 3" > 0) or
                         (GrSetup2."GE/Standard Vacation 3" > 0) or
                         (GrSetup2."GE/From Age 4" > 0) or
                         (GrSetup2."GE/Until Age 4" > 0) or
                         (GrSetup2."GE/Standard Vacation 4" > 0) or
                         (GrSetup2."GE/From Age 5" > 0) or
                         (GrSetup2."GE/Until Age 5" > 0) or
                         (GrSetup2."GE/Standard Vacation 5" > 0) then begin
                        LbTarifVac := true;
                      end;
                      if (GrSetup2."GE/From Belonging to Comp. 1" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 1" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 1" > 0) or
                         (GrSetup2."GE/From Belonging to Comp. 2" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 2" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 2" > 0) or
                         (GrSetup2."GE/From Belonging to Comp. 3" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 3" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 3" > 0) or
                         (GrSetup2."GE/From Belonging to Comp. 4" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 4" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 4" > 0) or
                         (GrSetup2."GE/From Belonging to Comp. 5" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 5" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 5" > 0) or
                         (GrSetup2."GE/From Belonging to Comp. 6" > 0) or
                         (GrSetup2."GE/Until Belonging to Comp. 6" > 0) or
                         (GrSetup2."GE/Agreed Vacation Comp. 6" > 0) then begin
                        LbCompanyVac := true;
                      end;
                      if (LbTarifVac = true) and (LbCompanyVac = true) then begin
                        LiTarifVacYears := 0;
                        LiCompanyVacYears := 0;
                        LiYears := -2;
                        LdDate := GdToDat + 1;
                        if (GvEmployee."Date of Birth" <> 0D) and (GvEmployee."Date of Birth" < LdDate) then begin
                          LiYear := Date2DMY(LdDate,3);
                          LiMonth := Date2DMY(LdDate,2);
                          LiDay := Date2DMY(LdDate,1);
                          if (LiMonth = 2) and (LiDay = 29) then begin
                            LiDay := 28;
                          end;
                          repeat
                            LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                            LiYears := LiYears + 1;
                            LiYear := LiYear - 1;
                          until LdDate < GvEmployee."Date of Birth";
                          LiTarifVacYears := LiYears;
                        end;
                        LiYears := -2;
                        LdDate := GdToDat + 1;
                        if (GvEmployee."Employment Date" <> 0D) and (GvEmployee."Employment Date" < LdDate) then begin
                          LiYear := Date2DMY(LdDate,3);
                          LiMonth := Date2DMY(LdDate,2);
                          LiDay := Date2DMY(LdDate,1);
                          if (LiMonth = 2) and (LiDay = 29) then begin
                            LiDay := 28;
                          end;
                          repeat
                            LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                            LiYears := LiYears + 1;
                            LiYear := LiYear - 1;
                          until LdDate < GvEmployee."Employment Date";
                          LiCompanyVacYears := LiYears;
                        end;
                        if (LiTarifVacYears > 0) or (LiCompanyVacYears > 0) then begin
                          GrSetup2.Reset;
                          if GrSetup2.Find('-') then begin
                            repeat
                              if (GrSetup2."GE/From Age 1" > 0) and
                                 (GrSetup2."GE/Until Age 1" > 0) and
                                 (GrSetup2."GE/Standard Vacation 1" > 0) then begin
                                if (LiTarifVacYears >= GrSetup2."GE/From Age 1") and
                                   (LiTarifVacYears <= GrSetup2."GE/Until Age 1") then begin
                                  if (LiCompanyVacYears >= GrSetup2."GE/From Belonging to Comp. 1") and
                                     (LiCompanyVacYears <= GrSetup2."GE/Until Belonging to Comp. 1") then begin
                                    GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 1";
                                  end;
                                end;
                              end;
                            until GrSetup2.Next = 0;
                          end;
                          GrSetup2.Get('1');
                        end;
                      end;
                      if (LbTarifVac = true) and (LbCompanyVac = false) then begin
                        LiYears := -2;
                        LdDate := GdToDat + 1;
                        if (GvEmployee."Date of Birth" <> 0D) and (GvEmployee."Date of Birth" < LdDate) then begin
                          LiYear := Date2DMY(LdDate,3);
                          LiMonth := Date2DMY(LdDate,2);
                          LiDay := Date2DMY(LdDate,1);
                          if (LiMonth = 2) and (LiDay = 29) then begin
                            LiDay := 28;
                          end;
                          repeat
                            LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                            LiYears := LiYears + 1;
                            LiYear := LiYear - 1;
                          until LdDate < GvEmployee."Date of Birth";
                          if LiYears > 0 then begin
                            if (GrSetup2."GE/From Age 1" > 0) and
                               (GrSetup2."GE/Until Age 1" > 0) and
                               (GrSetup2."GE/Standard Vacation 1" > 0) then begin
                              if (LiYears >= GrSetup2."GE/From Age 1") and
                                 (LiYears <= GrSetup2."GE/Until Age 1") then begin
                                GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 1";
                              end;
                            end;
                            if (GrSetup2."GE/From Age 2" > 0) and
                               (GrSetup2."GE/Until Age 2" > 0) and
                               (GrSetup2."GE/Standard Vacation 2" > 0) then begin
                              if (LiYears >= GrSetup2."GE/From Age 2") and
                                 (LiYears <= GrSetup2."GE/Until Age 2") then begin
                                GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 2";
                              end;
                            end;
                            if (GrSetup2."GE/From Age 3" > 0) and
                               (GrSetup2."GE/Until Age 3" > 0) and
                               (GrSetup2."GE/Standard Vacation 3" > 0) then begin
                              if (LiYears >= GrSetup2."GE/From Age 3") and
                                 (LiYears <= GrSetup2."GE/Until Age 3") then begin
                                GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 3";
                              end;
                            end;
                            if (GrSetup2."GE/From Age 4" > 0) and
                               (GrSetup2."GE/Until Age 4" > 0) and
                               (GrSetup2."GE/Standard Vacation 4" > 0) then begin
                              if (LiYears >= GrSetup2."GE/From Age 4") and
                                 (LiYears <= GrSetup2."GE/Until Age 4") then begin
                                GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 4";
                              end;
                            end;
                            if (GrSetup2."GE/From Age 5" > 0) and
                               (GrSetup2."GE/Until Age 5" > 0) and
                               (GrSetup2."GE/Standard Vacation 5" > 0) then begin
                              if (LiYears >= GrSetup2."GE/From Age 5") and
                                 (LiYears <= GrSetup2."GE/Until Age 5") then begin
                                GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Standard Vacation 5";
                              end;
                            end;
                          end;
                        end;
                      end;
                      if (LbTarifVac = false) and (LbCompanyVac = true) then begin
                        LiYears := -2;
                        LdDate := GdToDat + 1;
                        if (GvEmployee."Employment Date" <> 0D) and (GvEmployee."Employment Date" < LdDate) then begin
                          LiYear := Date2DMY(LdDate,3);
                          LiMonth := Date2DMY(LdDate,2);
                          LiDay := Date2DMY(LdDate,1);
                          if (LiMonth = 2) and (LiDay = 29) then begin
                            LiDay := 28;
                          end;
                          repeat
                            LdDate := DMY2Date(LiDay,LiMonth,LiYear);
                            LiYears := LiYears + 1;
                            LiYear := LiYear - 1;
                          until LdDate < GvEmployee."Employment Date";
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 1") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 1") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 1";
                          end;
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 2") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 2") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 2";
                          end;
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 3") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 3") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 3";
                          end;
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 4") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 4") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 4";
                          end;
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 5") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 5") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 5";
                          end;
                          if (LiYears >= GrSetup2."GE/From Belonging to Comp. 6") and
                             (LiYears <= GrSetup2."GE/Until Belonging to Comp. 6") then begin
                            GvEmployee."Std. Vac. Entitlem. Days" := GrSetup2."GE/Agreed Vacation Comp. 6";
                          end;
                        end;
                      end;
                      if LdToDat > GrSetup."GE/End of Current Year" then begin
                        LdFrDat := GrSetup."GE/End of Current Year" + 1;
                        GvEmployee.SetRange(GvEmployee."Vacation Taken - Filter",LdFrDat,LdToDat);
                        GvEmployee.SetRange(GvEmployee."Vacation Planned - Filter",LdFrDat,LdToDat);
                        GvEmployee.CalcFields(GvEmployee."Standard Vac. Days taken");
                        GvEmployee.CalcFields(GvEmployee."Handic. Vac. 1 Days taken");
                        GvEmployee.CalcFields(GvEmployee."Special Vac. 2 Days taken");
                        GvEmployee.CalcFields(GvEmployee."Special Vac. 3 Days taken");
                      end;
                      GvEmployee."Rem. Vac. Days taken" := GvEmployee."Std. Vac. Entitlem. Days" +
                        GvEmployee."Handic. Vac. Entitlem. Days" +
                        GvEmployee."Vacation Payed Days" +
                        GvEmployee."Spec. Vac.3 Entitlem. Days" +
                        GvEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                        GvEmployee."Handic. Vac.1 Days Car. Fwd." +
                        GvEmployee."Vacation Expired Days" +
                        GvEmployee."Vacation Add. Limited Days" -
                        GvEmployee."Standard Vac. Days taken" -
                        GvEmployee."Handic. Vac. 1 Days taken" -
                        GvEmployee."Special Vac. 2 Days taken" -
                        GvEmployee."Special Vac. 3 Days taken";
                      GvEmployee.Modify;
                      LnVal := GvEmployee."Rem. Vac. Days taken";
                    end;
                  end;
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::"RU.Vj.Tg":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." -
                    GuStdServices.CalculateVacTaken(GrEmployee."No.",LdToDat);
                  if LnVal > 0 then begin
                    GvTimeAcc.Value := LnVal;
                    GvTimeAcc.Protected := true;
                    GvTimeAcc.Modify;
                  end;
                end;
              PoAssign::"RU.St":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnVal := GuStdServices.CalculateRemVacHours(GrEmployee."No.",LdToDat);
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::"RU.Vj.St":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." -
                    GuStdServices.CalculateVacTakenHours(GrEmployee."No.",LdToDat);
                  if LnVal > 0 then begin
                    GvTimeAcc.Value := LnVal;
                    GvTimeAcc.Protected := true;
                    GvTimeAcc.Modify;
                  end;
                end;
              PoAssign::"U.Ansp.":
                begin
                  if GrSetup."GE/Separated Handic. Vac." then begin
                    LnVal := GrEmployee."Std. Vac. Entitlem. Days" + GrEmployee."Vacation Payed Days" +
                      GrEmployee."Spec. Vac.3 Entitlem. Days" + GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                      GrEmployee."Vacation Expired Days" + GrEmployee."Vacation Add. Limited Days";
                  end else begin
                    LnVal := GrEmployee."Std. Vac. Entitlem. Days" + GrEmployee."Handic. Vac. Entitlem. Days" +
                      GrEmployee."Vacation Payed Days" + GrEmployee."Spec. Vac.3 Entitlem. Days" +
                      GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." + GrEmployee."Handic. Vac.1 Days Car. Fwd." +
                      GrEmployee."Vacation Expired Days" + GrEmployee."Vacation Add. Limited Days";
                  end;
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::"BU.Ansp.":
                begin
                  if GrSetup."GE/Separated Handic. Vac." then begin
                    LnVal := GrEmployee."Handic. Vac. Entitlem. Days" + GrEmployee."Handic. Vac.1 Days Car. Fwd.";
                  end;
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::"BRU.Tg":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnVal := GuStdServices.CalculateHandicapRemVac(GrEmployee."No.",LdToDat);
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::TU:
                begin
                  LnVal := GrEmployee."Std. Vac. Entitlem. Days";
                  GvTimeAcc.Value := LnVal;
                  GvTimeAcc.Protected := true;
                  GvTimeAcc.Modify;
                end;
              PoAssign::"Alt-U.lös":
                begin
                  LdToDat := GrSetup."GE/End of Current Period";
                  if GrEmployee."Pay Group No." <> '' then begin
                    if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                      if (GrPayGroup."Begin current Period" <> 0D) and
                         (GrPayGroup."End current Period" <> 0D) then begin
                        LdToDat := GrPayGroup."End current Period";
                      end;
                    end;
                  end;
                  LnLost := 0;
                  LnEntitled := GrEmployee."Std. Vac. Entitlem. Days" +
                    GrEmployee."Handic. Vac. Entitlem. Days" +
                    GrEmployee."Vacation Payed Days" +
                    GrEmployee."Spec. Vac.3 Entitlem. Days" +
                    GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                    GrEmployee."Handic. Vac.1 Days Car. Fwd." +
                    GrEmployee."Vacation Add. Limited Days";
                  LnCarFwd := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                    GrEmployee."Handic. Vac.1 Days Car. Fwd.";
                  LnRemVac := GuStdServices.CalculateRemVac(GrEmployee."No.",LdToDat);
                  LnTaken := LnEntitled - LnRemVac;
                  if (LnCarFwd > 0) and (LnTaken > 0) then begin
                    LnLost := LnCarFwd - LnTaken;
                    if LnLost < 0 then begin
                      LnLost := 0;
                    end;
                    GrEmployee."Vacation Expired Days" := LnLost * (-1);
                    GrEmployee.Modify;
                    FillRemVacEmpl;
                    GvTimeAcc.Value := LnLost;
                    GvTimeAcc.Protected := true;
                    GvTimeAcc.Modify;
                  end;
                end;
              PoAssign::"ZO-St":
                begin
                  if (GrEmployee."Time Object No." <> '') and (GrTimeObj.Get(GrEmployee."Time Object No.") = true) then begin
                    if GrTimeObj."Target Time per Week" > 0 then begin
                      GvTimeAcc.Value := GrTimeObj."Target Time per Week" * 60;
                      GvTimeAcc.Protected := true;
                      GvTimeAcc.Modify;
                    end;
                  end;
                end;
              PoAssign::"Anz.AT":
                begin
                  if GrCASE."Then Period Working Days" > 0 then begin
                    LdFrDate := 0D;
                    LdToDate := 0D;
                    case GrCASE."Then Period Working Days" of
                      GrCASE."Then Period Working Days"::"Current Period":
                        begin
                          LdFrDate := GdFrDat;
                          LdToDate := GdToDat;
                        end;
                      GrCASE."Then Period Working Days"::"Previous Period":
                        begin
                          LdFrDate := GuStdServices.TvGoMonth(GdFrDat,-1,false,false);;
                          LdToDate := GdFrDat - 1;
                        end;
                      GrCASE."Then Period Working Days"::"Next Period":
                        begin
                          LdFrDate := GuStdServices.TvGoMonth(GdFrDat,1,false,false);
                          LdToDate := GuStdServices.TvGoMonth(GdFrDat,2,false,false) - 1;
                        end;
                      GrCASE."Then Period Working Days"::"Current Year":
                        begin
                          LdFrDate := GuStdServices.TvGoYear(GdFrDat,0,true,false);
                          LdToDate := GuStdServices.TvGoYear(GdFrDat,1,true,false) - 1;
                        end;
                      GrCASE."Then Period Working Days"::"Previous Year":
                        begin
                          LdFrDate := GuStdServices.TvGoYear(GdFrDat,-1,true,false);
                          LdToDate := GuStdServices.TvGoYear(GdFrDat,0,true,false) - 1;
                        end;
                      GrCASE."Then Period Working Days"::"Next Year":
                        begin
                          LdFrDate := GuStdServices.TvGoYear(GdFrDat,1,true,false);
                          LdToDate := GuStdServices.TvGoYear(GdFrDat,2,true,false) - 1;
                        end;
                    end;
                    if (LdFrDate <> 0D) and (LdToDate <> 0D) and (LdFrDate <= LdToDate) then begin
                      LiWorkDays := GuStdServices.TvWorkDays(GrEmployee,LdFrDate,LdToDate,
                        GrCASE."Then only at Target Times",GrCASE."Then inclusive Public Holidays",GrCASE."Then Calendar Days");
                      if LiWorkDays > 0 then begin
                        GvTimeAcc.Value := LiWorkDays;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    end;
                  end;
                end;
            end;
            if FillPayTimeTypeWoAddingValue(GrTimeEntry."Department No.",
              GrTimeEntry."Order No.",GrTimeEntry."Task No.",GrTimeEntry."Dimension 1",
              GrTimeEntry."Dimension 2",GrTimeEntry."Dimension 3",GrTimeEntry."Dimension 4") then;
          end;
          exit;
        end;
        if PcTAGroup <> '' then begin
          GrTAGrLine.Reset;
          GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.",PcTAGroup);
          if GrTAGrLine.Find('-') then begin
            repeat
              if GrTAGrLine."Time Account No." <> '' then begin
                if GvTimeAcc.Get(GrTAGrLine."Time Account No.") then begin
                  case PoAssign of
                    PoAssign::gleich:
                      begin
                        if (PcTimeAcc2 <> '') then begin
                          if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                            LnVal := GvTimeAcc.Value;
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end else begin
                          if PcAlgo <> '' then begin
                            LnVal := CaseThen2(PcAlgo);
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end else begin
                            GvTimeAcc.Value := PnConstant;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end;
                      end;
                    PoAssign::plus:
                      begin
                        if (PcTimeAcc2 <> '') then begin
                          if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                            LnVal := GvTimeAcc.Value;
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := GvTimeAcc.Value + LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end else begin
                          if PcAlgo <> '' then begin
                            LnVal := CaseThen2(PcAlgo);
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := GvTimeAcc.Value + LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end else begin
                            GvTimeAcc.Value := GvTimeAcc.Value + PnConstant;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end;
                      end;
                    PoAssign::minus:
                      begin
                        if (PcTimeAcc2 <> '') then begin
                          if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                            LnVal := GvTimeAcc.Value;
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := GvTimeAcc.Value - LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end else begin
                          if PcAlgo <> '' then begin
                            LnVal := CaseThen2(PcAlgo);
                            GvTimeAcc.Get(GrTAGrLine."Time Account No.");
                            GvTimeAcc.Value := GvTimeAcc.Value - LnVal;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end else begin
                            GvTimeAcc.Value := GvTimeAcc.Value - PnConstant;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end;
                      end;
                    PoAssign::"rund.1/0.5/0.25/0.24":
                      begin
                        case PnConstant of
                          1:
                            begin
                              GvTimeAcc.Value := Round((GvTimeAcc.Value / 60),PnConstant,'=') * 60;
                              GvTimeAcc.Protected := true;
                              GvTimeAcc.Modify;
                            end;
                          0.5:
                            begin
                              LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              LtVal := Format(LnVal);
                              LtHours := '';
                              LtMinutes := '';
                              LbMinuteComma := false;
                              LbMinutePoint := false;
                              for LiI := 1 to StrLen(LtVal) do begin
                                LtByte := CopyStr(LtVal,LiI,1);
                                if (LtByte = '.') or (LtByte = ',') then begin
                                  if (LtByte = '.') then begin
                                    LbMinutePoint := true;
                                  end;
                                  if (LtByte = ',') then begin
                                    LbMinuteComma := true;
                                  end;
                                end else begin
                                  if (not LbMinutePoint) and (not LbMinuteComma) then begin
                                    LtHours := LtHours + LtByte;
                                  end;
                                end;
                              end;
                              Evaluate(LnHours,LtHours);
                              LnMinutes := LnVal - LnHours;
                              if (LnMinutes > 0) and (LnMinutes < 0.25) then begin
                                LnMinutes := 0;
                              end;
                              if (LnMinutes >= 0.25) and (LnMinutes < 0.75) then begin
                                LnMinutes := 0.5;
                              end;
                              if LnMinutes >= 0.75  then begin
                                LnMinutes := 1;
                              end;
                              LnVal := LnHours + LnMinutes;
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              GvTimeAcc.Value := LnVal * 60;
                              GvTimeAcc.Modify;
                            end;
                          0.25:
                            begin
                              LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              LtVal := Format(LnVal);
                              LtHours := '';
                              LtMinutes := '';
                              LbMinuteComma := false;
                              LbMinutePoint := false;
                              for LiI := 1 to StrLen(LtVal) do begin
                                LtByte := CopyStr(LtVal,LiI,1);
                                if (LtByte = '.') or (LtByte = ',') then begin
                                  if (LtByte = '.') then begin
                                    LbMinutePoint := true;
                                  end;
                                  if (LtByte = ',') then begin
                                    LbMinuteComma := true;
                                  end;
                                end else begin
                                  if (not LbMinutePoint) and (not LbMinuteComma) then begin
                                    LtHours := LtHours + LtByte;
                                  end;
                                end;
                              end;
                              Evaluate(LnHours,LtHours);
                              LnMinutes := LnVal - LnHours;
                              if (LnMinutes > 0) and (LnMinutes <= 0.125) then begin
                                LnMinutes := 0;
                              end;
                              if (LnMinutes > 0.125) and (LnMinutes <= 0.375) then begin
                                LnMinutes := 0.25;
                              end;
                              if (LnMinutes > 0.375) and (LnMinutes <= 0.625) then begin
                                LnMinutes := 0.5;
                              end;
                              if (LnMinutes > 0.625) and (LnMinutes <= 0.875) then begin
                                LnMinutes := 0.75;
                              end;
                              if LnMinutes > 0.875  then begin
                                LnMinutes := 1;
                              end;
                              LnVal := LnHours + LnMinutes;
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              GvTimeAcc.Value := LnVal * 60;
                              GvTimeAcc.Protected := true;
                              GvTimeAcc.Modify;
                            end;
                          0.24:
                            begin
                              LnVal := Round((GvTimeAcc.Value / 60),0.01,'=');
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              LtVal := Format(LnVal);
                              LtHours := '';
                              LtMinutes := '';
                              LbMinuteComma := false;
                              LbMinutePoint := false;
                              for LiI := 1 to StrLen(LtVal) do begin
                                LtByte := CopyStr(LtVal,LiI,1);
                                if (LtByte = '.') or (LtByte = ',') then begin
                                  if (LtByte = '.') then begin
                                    LbMinutePoint := true;
                                  end;
                                  if (LtByte = ',') then begin
                                    LbMinuteComma := true;
                                  end;
                                end else begin
                                  if (not LbMinutePoint) and (not LbMinuteComma) then begin
                                    LtHours := LtHours + LtByte;
                                  end;
                                end;
                              end;
                              Evaluate(LnHours,LtHours);
                              LnMinutes := LnVal - LnHours;
                              if (LnMinutes > 0) and (LnMinutes < 0.25) then begin
                                LnMinutes := 0;
                              end;
                              if (LnMinutes >= 0.25) and (LnMinutes < 0.5) then begin
                                LnMinutes := 0.25;
                              end;
                              if (LnMinutes >= 0.5) and (LnMinutes < 0.75) then begin
                                LnMinutes := 0.5;
                              end;
                              if (LnMinutes >= 0.75) and (LnMinutes < 1) then begin
                                LnMinutes := 0.75;
                              end;
                              if LnMinutes >= 1 then begin
                                LnMinutes := 1;
                              end;
                              LnVal := LnHours + LnMinutes;
                              if GvTimeAcc.Value < 0 then begin
                                LnVal := LnVal * (-1);
                              end;
                              GvTimeAcc.Value := LnVal * 60;
                              GvTimeAcc.Protected := true;
                              GvTimeAcc.Modify;
                            end;
                        end;
                      end;
                    PoAssign::"RU.Tg":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnVal := GuStdServices.CalculateRemVac(GrEmployee."No.",LdToDat);
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::"RU.Vj.Tg":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." -
                          GuStdServices.CalculateVacTaken(GrEmployee."No.",LdToDat);
                        if LnVal > 0 then begin
                          GvTimeAcc.Value := LnVal;
                          GvTimeAcc.Protected := true;
                          GvTimeAcc.Modify;
                        end;
                      end;
                    PoAssign::"RU.St":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnVal := GuStdServices.CalculateRemVacHours(GrEmployee."No.",LdToDat);
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::"RU.Vj.St":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." -
                          GuStdServices.CalculateVacTakenHours(GrEmployee."No.",LdToDat);
                        if LnVal > 0 then begin
                          GvTimeAcc.Value := LnVal;
                          GvTimeAcc.Protected := true;
                          GvTimeAcc.Modify;
                        end;
                      end;
                    PoAssign::"U.Ansp.":
                      begin
                        if GrSetup."GE/Separated Handic. Vac." then begin
                          LnVal := GrEmployee."Std. Vac. Entitlem. Days" + GrEmployee."Vacation Payed Days" +
                            GrEmployee."Spec. Vac.3 Entitlem. Days" + GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                            GrEmployee."Vacation Expired Days" + GrEmployee."Vacation Add. Limited Days";
                        end else begin
                          LnVal := GrEmployee."Std. Vac. Entitlem. Days" +
                            GrEmployee."Handic. Vac. Entitlem. Days" +
                            GrEmployee."Vacation Payed Days" +
                            GrEmployee."Spec. Vac.3 Entitlem. Days" +
                            GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                            GrEmployee."Handic. Vac.1 Days Car. Fwd." +
                            GrEmployee."Vacation Expired Days" +
                            GrEmployee."Vacation Add. Limited Days";
                        end;
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::"BU.Ansp.":
                      begin
                        if GrSetup."GE/Separated Handic. Vac." then begin
                          LnVal := GrEmployee."Handic. Vac. Entitlem. Days" + GrEmployee."Handic. Vac.1 Days Car. Fwd.";
                        end;
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::"BRU.Tg":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnVal := GuStdServices.CalculateHandicapRemVac(GrEmployee."No.",LdToDat);
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::TU:
                      begin
                        LnVal := GrEmployee."Std. Vac. Entitlem. Days";
                        GvTimeAcc.Value := LnVal;
                        GvTimeAcc.Protected := true;
                        GvTimeAcc.Modify;
                      end;
                    PoAssign::"Alt-U.lös":
                      begin
                        LdToDat := GrSetup."GE/End of Current Period";
                        if GrEmployee."Pay Group No." <> '' then begin
                          if GrPayGroup.Get(GrEmployee."Pay Group No.",4) then begin
                            if (GrPayGroup."Begin current Period" <> 0D) and
                               (GrPayGroup."End current Period" <> 0D) then begin
                              LdToDat := GrPayGroup."End current Period";
                            end;
                          end;
                        end;
                        LnLost := 0;
                        LnEntitled := GrEmployee."Std. Vac. Entitlem. Days" +
                          GrEmployee."Handic. Vac. Entitlem. Days" +
                          GrEmployee."Vacation Payed Days" +
                          GrEmployee."Spec. Vac.3 Entitlem. Days" +
                          GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                          GrEmployee."Handic. Vac.1 Days Car. Fwd." +
                          GrEmployee."Vacation Add. Limited Days";
                        LnCarFwd := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." +
                          GrEmployee."Handic. Vac.1 Days Car. Fwd.";
                        LnRemVac := GuStdServices.CalculateRemVac(GrEmployee."No.",LdToDat);
                        LnTaken := LnEntitled - LnRemVac;
                        if (LnCarFwd > 0) and (LnTaken > 0) then begin
                          LnLost := LnCarFwd - LnTaken;
                          if LnLost < 0 then begin
                            LnLost := 0;
                          end;
                          GrEmployee."Vacation Expired Days" := LnLost * (-1);
                          GrEmployee.Modify;
                          FillRemVacEmpl;
                          GvTimeAcc.Value := LnLost;
                          GvTimeAcc.Protected := true;
                          GvTimeAcc.Modify;
                        end;
                      end;
                    PoAssign::"ZO-St":
                      begin
                        if (GrEmployee."Time Object No." <> '') and (GrTimeObj.Get(GrEmployee."Time Object No.") = true) then begin
                          if GrTimeObj."Target Time per Week" > 0 then begin
                            GvTimeAcc.Value := GrTimeObj."Target Time per Week" * 60;
                            GvTimeAcc.Protected := true;
                            GvTimeAcc.Modify;
                          end;
                        end;
                      end;
                    PoAssign::"Anz.AT":
                      begin
                        if GrCASE."Then Period Working Days" > 0 then begin
                          LdFrDate := 0D;
                          LdToDate := 0D;
                          case GrCASE."Then Period Working Days" of
                            GrCASE."Then Period Working Days"::"Current Period":
                              begin
                                LdFrDate := GdFrDat;
                                LdToDate := GdToDat;
                              end;
                            GrCASE."Then Period Working Days"::"Previous Period":
                              begin
                                LdFrDate := GuStdServices.TvGoMonth(GdFrDat,-1,false,false);;
                                LdToDate := GdFrDat - 1;
                              end;
                            GrCASE."Then Period Working Days"::"Next Period":
                              begin
                                LdFrDate := GuStdServices.TvGoMonth(GdFrDat,1,false,false);
                                LdToDate := GuStdServices.TvGoMonth(GdFrDat,2,false,false) - 1;
                              end;
                            GrCASE."Then Period Working Days"::"Current Year":
                              begin
                                LdFrDate := GuStdServices.TvGoYear(GdFrDat,0,true,false);
                                LdToDate := GuStdServices.TvGoYear(GdFrDat,1,true,false) - 1;
                              end;
                            GrCASE."Then Period Working Days"::"Previous Year":
                              begin
                                LdFrDate := GuStdServices.TvGoYear(GdFrDat,-1,true,false);
                                LdToDate := GuStdServices.TvGoYear(GdFrDat,0,true,false) - 1;
                              end;
                            GrCASE."Then Period Working Days"::"Next Year":
                              begin
                                LdFrDate := GuStdServices.TvGoYear(GdFrDat,1,true,false);
                                LdToDate := GuStdServices.TvGoYear(GdFrDat,2,true,false) - 1;
                              end;
                          end;
                          if (LdFrDate <> 0D) and (LdToDate <> 0D) and (LdFrDate <= LdToDate) then begin
                            LiWorkDays := GuStdServices.TvWorkDays(GrEmployee,LdFrDate,LdToDate,
                              GrCASE."Then only at Target Times",GrCASE."Then inclusive Public Holidays",GrCASE."Then Calendar Days");
                            if LiWorkDays > 0 then begin
                              GvTimeAcc.Value := LiWorkDays;
                              GvTimeAcc.Protected := true;
                              GvTimeAcc.Modify;
                            end;
                          end;
                        end;
                      end;
                  end;
                  if FillPayTimeTypeWoAddingValue(GrTimeEntry."Department No.",
                       GrTimeEntry."Order No.",GrTimeEntry."Task No.",GrTimeEntry."Dimension 1",
                       GrTimeEntry."Dimension 2",GrTimeEntry."Dimension 3",GrTimeEntry."Dimension 4") then;
                end;
              end;
            until GrTAGrLine.Next = 0;
          end;
          exit;
        end;
        if PcEmplIndiv = '' then begin
          exit;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",PcEmplIndiv);
        if GrCASE."Period Data from Empl.-Fields" then begin
          if GrEmplFieldLine.Find('-') then begin
            repeat
              LbFlag := false;
              if (GrEmplFieldLine."Period Begin" <> 0D) or (GrEmplFieldLine."Period End" <> 0D) then begin
                if GrEmplFieldLine."Period Begin" = 0D then begin
                  if (GdFrDat >= 20000101D) and (GdFrDat <= GrEmplFieldLine."Period End") then begin
                    LbFlag := true;
                  end;
                end else begin
                  if GrEmplFieldLine."Period End" = 0D then begin
                    if (GdFrDat >= GrEmplFieldLine."Period Begin") and (GdFrDat <= 20991231D) then begin
                      LbFlag := true;
                    end;
                  end else begin
                    if (GdFrDat >= GrEmplFieldLine."Period Begin") and
                       (GdFrDat <= GrEmplFieldLine."Period End") then begin
                      LbFlag := true;
                    end;
                  end;
                end;
              end else begin
                LbFlag := true;
              end;
              if LbFlag = true then begin
                case PoAssign of
                  PoAssign::gleich:
                    begin
                      if (PcTimeAcc2 <> '') then begin
                        if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (GvTimeAcc.Value / 60);
                          GrEmplFieldLine.Modify;
                        end;
                      end else begin
                        if PcAlgo <> '' then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (CaseThen2(PcAlgo) / 60);
                          GrEmplFieldLine.Modify;
                        end else begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (PnConstant / 60);
                          GrEmplFieldLine.Modify;
                        end;
                     end;
                   end;
                  PoAssign::plus:
                    begin
                      if (PcTimeAcc2 <> '') then begin
                        if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                            (GvTimeAcc.Value / 60);
                          GrEmplFieldLine.Modify;
                        end;
                      end else begin
                        if PcAlgo <> '' then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                            (CaseThen2(PcAlgo) / 60);
                          GrEmplFieldLine.Modify;
                        end else begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                            (PnConstant / 60);
                          GrEmplFieldLine.Modify;
                        end;
                      end;
                    end;
                   PoAssign::minus:
                    begin
                      if (PcTimeAcc2 <> '') then begin
                        if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                            (GvTimeAcc.Value / 60);
                          GrEmplFieldLine.Modify;
                        end;
                      end else begin
                        if PcAlgo <> '' then begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                            (CaseThen2(PcAlgo) / 60);
                          GrEmplFieldLine.Modify;
                        end else begin
                          GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                            (PnConstant / 60);
                          GrEmplFieldLine.Modify;
                        end;
                      end;
                    end;
                end;
              end;
            until GrEmplFieldLine.Next = 0;
            if not LbFlag then begin
              exit;
            end;
          end else begin
            exit;
          end;
        end else begin
          if GrEmplFieldLine.Find('-') then begin
            case PoAssign of
              PoAssign::gleich:
                begin
                  if (PcTimeAcc2 <> '') then begin
                    if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (GvTimeAcc.Value / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end else begin
                    if PcAlgo <> '' then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (CaseThen2(PcAlgo) / 60);
                      GrEmplFieldLine.Modify;
                    end else begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := (PnConstant / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end;
                end;
              PoAssign::plus:
                begin
                  if (PcTimeAcc2 <> '') then begin
                    if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                        (GvTimeAcc.Value / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end else begin
                    if PcAlgo <> '' then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                        (CaseThen2(PcAlgo) / 60);
                      GrEmplFieldLine.Modify;
                    end else begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" +
                        (PnConstant / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end;
                end;
              PoAssign::minus:
                begin
                  if (PcTimeAcc2 <> '') then begin
                    if (GvTimeAcc.Get(PcTimeAcc2)) then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                        (GvTimeAcc.Value / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end else begin
                    if PcAlgo <> '' then begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                        (CaseThen2(PcAlgo) / 60);
                      GrEmplFieldLine.Modify;
                    end else begin
                      GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" := GrEmplFieldLine."Decimal Value (Hrs/Day/Curr)" -
                        (PnConstant / 60);
                      GrEmplFieldLine.Modify;
                    end;
                  end;
                end;
            end;
          end else begin
            exit;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..267
                        GvEmployee.DeleteAll;
        #271..535
                  LnVal := GuStdServices.CalculateRemVacHours(GrEmployee."No.",LdToDat) * 60;
        #537..552
                    GuStdServices.CalculateVacTakenHours(GrEmployee."No.",LdToDat) * 60;
        #554..602
                  GuStdServices.CalculateVacData(GrEmployee."No.",GdToDat,LnTarifVac,LnHandVac,
                    LnSpecVac2,LnSpecVac3,LnTarifVacCar,LnHandVacCar,LnSpecVac2Car,LnSpecVac3Car);
                  LnVal := LnTarifVac;
        #604..701
              PoAssign::"UEB.Vj.Tg":
                begin
                  LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y.";
                  if LnVal <> 0 then begin
                    GvTimeAcc.Value := LnVal;
                    GvTimeAcc.Protected := true;
                    GvTimeAcc.Modify;
        #1328..1330
        #703..991
                        LnVal := GuStdServices.CalculateRemVacHours(GrEmployee."No.",LdToDat) * 60;
        #993..1008
                          GuStdServices.CalculateVacTakenHours(GrEmployee."No.",LdToDat) * 60;
        #1010..1062
                        GuStdServices.CalculateVacData(GrEmployee."No.",GdToDat,LnTarifVac,LnHandVac,
                          LnSpecVac2,LnSpecVac3,LnTarifVacCar,LnHandVacCar,LnSpecVac2Car,LnSpecVac3Car);
                        LnVal := LnTarifVac;
        #1064..1161
                    PoAssign::"UEB.Vj.Tg":
                      begin
                        LnVal := GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y.";
                        if LnVal <> 0 then begin
                          GvTimeAcc.Value := LnVal;
                          GvTimeAcc.Protected := true;
                          GvTimeAcc.Modify;
                        end;
                      end;
        #1162..1334
        */
        //end;

    procedure "FillIndivHÖRMDatevLohn"()
    var
        LtFilename1: Text[250];
        LtFilename2: Text[250];
        LtFilename3: Text[250];
        LxFilesendDat1: File;
        LxFilesendDat2: File;
        LxFilesendDat3: File;
        LbFirst1: Boolean;
        LbFirst2: Boolean;
        LbFirst3: Boolean;
        LtRec: Text[250];
        LtField: Text[10];
        LiYear: Integer;
        LiMonth: Integer;
        LiDay: Integer;
        LbLoop: Boolean;
        LdDate: Date;
        LnBal: Decimal;
        LiI: Integer;
        LnI: Decimal;
        LtDec: Text[80];
        LnDecimal: Decimal;
        LcTimeAcc1: Code[20];
        LcTimeAcc2: Code[20];
        LcTimeAccAbs: Code[20];
        LcPayTypeIndiv: Code[20];
        LbFlag: Boolean;
        LcTimeAccHr: Code[20];
    begin
        //FillIndivHÖRMDatevLohn
        //vk01

        GrSetup3.Get('1');

        if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
            LxFilesendDat1.CreateTempFile;
            LtFilename1 := LxFilesendDat1.Name;
        end else begin
            Message(TgText021);
            exit;
        end;

        GwWindowMain.Open(TgField001 + TgField002);
        LxFilesendDat1.TextMode(true);

        if GrSetup3."HÖR/DATEVCompanyNo" = '' then begin
            LtRec := '20697;10714;';
        end else begin
            LtRec := GrSetup3."HÖR/DATEVCompanyNo" + ';';
            LtRec := LtRec + GrSetup3."HÖR/DATEVConsultantNo" + ';';
        end;

        LiMonth := Date2DMY(GdFrDat, 2);
        LtField := Format(LiMonth);
        while StrLen(LtField) < 2 do begin
            LtField := '0' + LtField;
        end;
        LtRec := LtRec + LtField + '/';
        LiYear := Date2DMY(GdFrDat, 3);
        LtField := Format(LiYear);
        while StrLen(LtField) < 2 do begin
            LtField := '0' + LtField;
        end;
        LtRec := LtRec + LtField;
        LxFilesendDat1.Write(LtRec);

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."All Modules Inactive", false);
        GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive", false);
        GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive", false);
        if GtFilterPayGroup <> '' then
            GrEmployee.SetFilter(GrEmployee."Pay Group No.", GtFilterPayGroup);
        GlobalFilter;

        if GrEmployee.Find('-') then begin
            repeat
                LbLoop := false;
                if not GuStdServices.TvUserCheck(GrEmployee, false) then begin
                    LbLoop := true;
                end;
                if not LbLoop then begin
                    GwWindowMain.Update(1, GrEmployee."No.");
                    GwWindowMain.Update(2, GrEmployee.Name);

                    GrPeriodEntry.Reset;
                    GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.", GrEmployee."No.");
                    GrPeriodEntry.SetRange(GrPeriodEntry."Process No.", GiProc);
                    GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay", false);
                    if GrPeriodEntry.Find('-') then begin
                        repeat
                            if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
                                if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
                                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                                        if LbFirst1 then begin
                                            LbFirst1 := false;

                                            if GrSetup3."HÖR/DATEVCompanyNo" = '' then begin
                                                LtRec := '20697;10714;';
                                            end else begin
                                                LtRec := GrSetup3."HÖR/DATEVCompanyNo" + ';';
                                                LtRec := LtRec + GrSetup3."HÖR/DATEVConsultantNo" + ';';
                                            end;

                                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date", 2);
                                            LtField := Format(LiMonth);
                                            while StrLen(LtField) < 2 do begin
                                                LtField := '0' + LtField;
                                            end;
                                            LtRec := LtRec + LtField + '/';
                                            LiYear := Date2DMY(GrPeriodEntry."From Period Date", 3);
                                            LtField := Format(LiYear);
                                            while StrLen(LtField) < 2 do begin
                                                LtField := '0' + LtField;
                                            end;
                                            LtRec := LtRec + LtField;
                                            LxFilesendDat1.Write(LtRec);
                                        end;

                                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                                            LtRec := GrEmployee."Employee No. - Payroll" + ';;;';
                                        end else begin
                                            if Evaluate(LiI, GrEmployee."No.") then begin
                                                LtRec := Format(LiI) + ';;;';
                                            end else begin
                                                LtRec := GrEmployee."No." + ';;;';
                                            end;
                                        end;
                                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;';

                                        LnDecimal := Round(GrPeriodEntry."Time Account Value", 0.01, '=');
                                        if LnDecimal <> 0 then begin
                                            LnI := Round(LnDecimal, 1);
                                            if LnI = LnDecimal then begin
                                                LtDec := Format(LnDecimal) + ',00';
                                            end else begin
                                                LnI := Round(LnDecimal * 10, 1);
                                                if LnI = LnDecimal * 10 then begin
                                                    LtDec := Format(LnDecimal, 0) + '0';
                                                end else begin
                                                    LtDec := Format(LnDecimal, 0);
                                                end;
                                            end;
                                        end;

                                        LtRec := LtRec + LtDec + ';;;;';
                                        LxFilesendDat1.Write(LtRec);

                                    end;
                                end;
                            end;
                        until GrPeriodEntry.Next = 0;
                    end;

                    LcTimeAcc1 := '';
                    LcTimeAcc2 := '';
                    LcTimeAccAbs := '';
                    GdDate := GdFrDat;
                    repeat
                        if GrTimePlan.Get(GrEmployee."No.", GdDate) then begin
                            if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                               (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                                if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                                   (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                    LbFlag := true;
                                    if GcFilterTAGroup <> '' then begin
                                        LbFlag := false;
                                        GrTAGrLine.Reset;
                                        GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                        if GrTAGrLine.Find('-') then begin
                                            repeat
                                                if GrTAGrLine."Time Account No." <> '' then begin
                                                    if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                                        LbFlag := true;
                                                    end;
                                                end;
                                            until (LbFlag = true) or (GrTAGrLine.Next = 0);
                                        end;
                                    end;
                                    if LbFlag then begin
                                        LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
                                        LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
                                        LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                        if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                                            LcTimeAccHr := GrTimeAcc."Datev/AK";
                                        end else begin
                                            LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                                        end;

                                        if GrEmployee."Employee No. - Payroll" <> '' then begin
                                            LtRec := GrEmployee."Employee No. - Payroll" + ';';
                                        end else begin
                                            if Evaluate(LiI, GrEmployee."No.") then begin
                                                LtRec := Format(LiI) + ';';
                                            end else begin
                                                LtRec := GrEmployee."No." + ';';
                                            end;
                                        end;

                                        LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                        if GrEmployee."Pay Group No." = 'GEW' then begin
                                            LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
                                        end else begin
                                            LcPayTypeIndiv := '';
                                        end;
                                        LtRec := LtRec + LcPayTypeIndiv + ';';

                                        LnDecimal := 0;
                                        GrTimeEntry.Reset;
                                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                        GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                        if GrTimeEntry.Find('-') then begin
                                            repeat
                                                LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                            until GrTimeEntry.Next = 0;
                                        end;
                                        if LnDecimal <> 0 then begin
                                            LnI := Round(LnDecimal, 1);
                                            if LnI = LnDecimal then begin
                                                LtDec := Format(LnDecimal) + ',00';
                                            end else begin
                                                LnI := Round(LnDecimal * 10, 1);
                                                if LnI = LnDecimal * 10 then begin
                                                    LtDec := Format(LnDecimal, 0) + '0';
                                                end else begin
                                                    LtDec := Format(LnDecimal, 0);
                                                end;
                                            end;

                                            LtRec := LtRec + LtDec + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset;
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                            if GrTimeEntry.Find('-') then begin
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next = 0;
                                            end;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then begin
                                                    LtDec := Format(LnDecimal) + ',00';
                                                end else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then begin
                                                        LtDec := Format(LnDecimal, 0) + '0';
                                                    end else begin
                                                        LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                            end;
                                            LtRec := LtRec + LtDec + ';;;;;';
                                            LxFilesendDat1.Write(LtRec);
                                        end;
                                    end;
                                end;
                            end else begin
                                if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                        LbFlag := true;
                                        if GcFilterTAGroup <> '' then begin
                                            LbFlag := false;
                                            GrTAGrLine.Reset;
                                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                            if GrTAGrLine.Find('-') then begin
                                                repeat
                                                    if GrTAGrLine."Time Account No." <> '' then begin
                                                        if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                                            LbFlag := true;
                                                        end;
                                                    end;
                                                until (LbFlag = true) or (GrTAGrLine.Next = 0);
                                            end;
                                        end;
                                        if LbFlag then begin
                                            LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                                                LcTimeAccHr := GrTimeAcc."Datev/AK";
                                            end else begin
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                                            end;

                                            if GrEmployee."Pay Group No." = 'GEW' then begin
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';';
                                            end else begin
                                                if Evaluate(LiI, GrEmployee."No.") then begin
                                                    LtRec := Format(LiI) + ';';
                                                end else begin
                                                    LtRec := GrEmployee."No." + ';';
                                                end;
                                            end;

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Division No." = '2' then begin
                                                LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
                                            end else begin
                                                LcPayTypeIndiv := '';
                                            end;
                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset;
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then begin
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next = 0;
                                            end;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then begin
                                                    LtDec := Format(LnDecimal) + ',00';
                                                end else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then begin
                                                        LtDec := Format(LnDecimal, 0) + '0';
                                                    end else begin
                                                        LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;

                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset;
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then begin
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next = 0;
                                                end;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then begin
                                                        LtDec := Format(LnDecimal) + ',00';
                                                    end else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then begin
                                                            LtDec := Format(LnDecimal, 0) + '0';
                                                        end else begin
                                                            LtDec := Format(LnDecimal, 0);
                                                        end;
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                LxFilesendDat1.Write(LtRec);
                                            end;
                                        end;
                                    end;
                                end;
                                if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") = true) and
                                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                        LbFlag := true;
                                        if GcFilterTAGroup <> '' then begin
                                            LbFlag := false;
                                            GrTAGrLine.Reset;
                                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                            if GrTAGrLine.Find('-') then begin
                                                repeat
                                                    if GrTAGrLine."Time Account No." <> '' then begin
                                                        if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
                                                            LbFlag := true;
                                                        end;
                                                    end;
                                                until (LbFlag = true) or (GrTAGrLine.Next = 0);
                                            end;
                                        end;
                                        if LbFlag then begin
                                            LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                                                LcTimeAccHr := GrTimeAcc."Datev/AK";
                                            end else begin
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                                            end;

                                            if GrEmployee."Employee No. - Payroll" <> '' then begin
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';';
                                            end else begin
                                                if Evaluate(LiI, GrEmployee."No.") then begin
                                                    LtRec := Format(LiI) + ';';
                                                end else begin
                                                    LtRec := GrEmployee."No." + ';';
                                                end;
                                            end;

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Pay Group No." = 'GEW' then begin
                                                LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
                                            end else begin
                                                LcPayTypeIndiv := '';
                                            end;
                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset;
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then begin
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next = 0;
                                            end;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then begin
                                                    LtDec := Format(LnDecimal) + ',00';
                                                end else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then begin
                                                        LtDec := Format(LnDecimal, 0) + '0';
                                                    end else begin
                                                        LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset;
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then begin
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next = 0;
                                                end;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then begin
                                                        LtDec := Format(LnDecimal) + ',00';
                                                    end else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then begin
                                                            LtDec := Format(LnDecimal, 0) + '0';
                                                        end else begin
                                                            LtDec := Format(LnDecimal, 0);
                                                        end;
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                LxFilesendDat1.Write(LtRec);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        if not GrEmployee."Absent Integration Inactive" then begin
                            GoRegion := GrSetup."GE/State No.";
                            if GrEmployee."State No." > 0 then
                                GoRegion := GrEmployee."State No.";
                            GrCalendar.Reset;
                            GrCalendar.SetRange(GrCalendar."State No.", GoRegion);
                            GrCalendar.SetRange(GrCalendar."Current Date", GdDate);
                            if GrCalendar.Find('-') then begin
                                if (GrCalendar."TA No. Public Holiday" <> '') and
                                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
                                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                                        LbFlag := true;
                                        if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
                                            if GrTimePlan.Get(GrEmployee."No.", GdDate) then begin
                                                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                                                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                                                    GrTAGrLine.Reset;
                                                    GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                                                    if GrTAGrLine.Find('-') then begin
                                                        repeat
                                                            if GrTAGrLine."Time Account No." <> '' then begin
                                                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
                                                                    LbFlag := false;
                                                                end;
                                                            end;
                                                        until (LbFlag = false) or (GrTAGrLine.Next = 0);
                                                    end;
                                                end;
                                            end;
                                        end;
                                        if LbFlag then begin
                                            LcTimeAcc1 := GrCalendar."TA No. Public Holiday";
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
                                                LcTimeAccHr := GrTimeAcc."Datev/AK";
                                            end else begin
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
                                            end;

                                            if GrEmployee."Employee No. - Payroll" <> '' then begin
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';';
                                            end else begin
                                                if Evaluate(LiI, GrEmployee."No.") then begin
                                                    LtRec := Format(LiI) + ';';
                                                end else begin
                                                    LtRec := GrEmployee."No." + ';';
                                                end;
                                            end;

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Pay Group No." = 'GEW' then begin
                                                LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
                                            end else begin
                                                LcPayTypeIndiv := '';
                                            end;

                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset;
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then begin
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next = 0;
                                            end;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then begin
                                                    LtDec := Format(LnDecimal) + ',00';
                                                end else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then begin
                                                        LtDec := Format(LnDecimal, 0) + '0';
                                                    end else begin
                                                        LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset;
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then begin
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next = 0;
                                                end;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then begin
                                                        LtDec := Format(LnDecimal) + ',00';
                                                    end else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then begin
                                                            LtDec := Format(LnDecimal, 0) + '0';
                                                        end else begin
                                                            LtDec := Format(LnDecimal, 0);
                                                        end;
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                LxFilesendDat1.Write(LtRec);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                        GdDate := GdDate + 1;
                    until GdDate > GdToDat;
                end;
            until GrEmployee.Next = 0;
        end;

        if not GbTestintegration then begin
            GiProcOld := GiProc;
            GrRemarkLine.Reset;
            GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
            GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
            if GrRemarkLine.Find('+') then begin
                GiProc := GrRemarkLine."Process No." + 1;
            end else begin
                GiProc := 1;
            end;
            GrRemarkLine.Init;
            GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
            GrRemarkLine."No." := Format(GiProc);
            GrRemarkLine."Line No." := 10000;
            GrRemarkLine.Insert;
            GrRemarkLine."Process No." := GiProc;
            GrRemarkLine."Entry Date" := Today;
            GrRemarkLine."Entry Time" := Time;
            GrRemarkLine."Created by User No." := UpperCase(UserId);
            GrRemarkLine."From Period Date" := GdFrDat;
            GrRemarkLine."To Period Date" := GdToDat;
            GrRemarkLine."Function Code" := TgField027;
            GrRemarkLine."Function Description" := TgField028;
            GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
            if GtDestCompany <> '' then begin
                GrRemarkLine.Company := GtDestCompany;
            end else begin
                GrRemarkLine.Company := CompanyName;
            end;
            GrRemarkLine."Processed Process No." := GiProcOld;
            GrRemarkLine."Employee Filter" := GtFilterEmployee;
            GrRemarkLine."Department Filter" := GtFilterDepartment;
            GrRemarkLine."Division Filter" := GtFilterDivision;
            GrRemarkLine."Activity Filter" := GtFilterActivity;
            GrRemarkLine."Company Filter" := GtFilterComp;
            GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
            GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
            GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
            GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
            GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
            GrRemarkLine.Modify;

            GrRemarkLine.Reset;
            GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
            GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
            if GrRemarkLine.Find('+') then begin
                GiProc := GrRemarkLine."Process No." + 1;
            end else begin
                GiProc := 1;
            end;
            GrRemarkLine.Init;
            GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
            GrRemarkLine."No." := Format(GiProc);
            GrRemarkLine."Line No." := 10000;
            GrRemarkLine.Insert;
            GrRemarkLine."Process No." := GiProc;
            GrRemarkLine."Entry Date" := Today;
            GrRemarkLine."Entry Time" := Time;
            GrRemarkLine."Created by User No." := UpperCase(UserId);
            GrRemarkLine."From Period Date" := GdFrDat;
            GrRemarkLine."To Period Date" := GdToDat;
            GrRemarkLine."Function Code" := TgField017;
            GrRemarkLine."Function Description" := TgField018;
            GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
            if GtDestCompany <> '' then begin
                GrRemarkLine.Company := GtDestCompany;
            end else begin
                GrRemarkLine.Company := CompanyName;
            end;
            GrRemarkLine."Processed Process No." := GiProcOld;
            GrRemarkLine."Employee Filter" := GtFilterEmployee;
            GrRemarkLine."Department Filter" := GtFilterDepartment;
            GrRemarkLine."Division Filter" := GtFilterDivision;
            GrRemarkLine."Activity Filter" := GtFilterActivity;
            GrRemarkLine."Company Filter" := GtFilterComp;
            GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
            GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
            GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
            GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
            GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
            GrRemarkLine.Modify;
        end;

        GwWindowMain.Close();

        LxFilesendDat1.CreateInStream(IStream);
        DownloadFromStream(IStream, TgField011, '', '', GrSetup."CC/Payroll Dest. Path/Sums 1");
        LxFilesendDat1.Close;

        Commit;

        GrEmployee.Reset;
        if GtFilterTestEmpl <> '' then
            GrEmployee.SetFilter(GrEmployee."No.", GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive", false);
        GlobalFilterInit;
        Message(TgText028);
    end;

    //Unsupported feature: Deletion (VariableCollection) on "FillIndivEMSBuchungsdaten(PROCEDURE 14).LiClocNum(Variable 1113500011)".


    //Unsupported feature: Property Modification (OptionString) on "CaseThen3(PROCEDURE 125).PoAssign(Parameter 1113500003)".

}

