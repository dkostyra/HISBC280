report 50073 "HISHBP PSA Job PSP"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // PSA Job PSP
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // alle
    // cdl  Christian Dunkel
    // mr   Michael Romano
    // ms
    // rd
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2002-06-11  SF                created
    // 02  2003-11-20  mr                ShowBudgetLines := TRUE
    // 03  2004-04-23  mr                BugFix: Printing with BudgetLines: Qty PSPLine was wrong, SalesAmount + CostAmount in SumLine was wrong
    // 04  2004-11-09  mr                BugFix: wrong ActualCost in budgetlines, if they were not budgeted
    //                                               ActualCost had no SumLine
    // 05  2005-11-08  mr                ST7-0121 PSP-Lines without Budgetlines: Redesign
    // 06  2006-01-23  mr                ST7-0177 BugFix
    // 07  2007-07-13  mr   1038         BudgetTextLines
    // 08  2007-01-15  mr   1038         New Key for BudgetTextLines
    // 09  2007-09-07  ms   3042         Sections - Budget Lines: New Fields placed
    // 10  2008-05-26  mr                Sums enlarged
    // 11  2008-06-17  mr                Preparation for 6.0: TextConst Page changed into Text001
    // 12  2008-07-02  Alle 3            Hidden fields added for report transformation. Code added for Loop Counter.
    // 13  2008-11-27  mr                Heading-Sum
    // 14  2009-12-10  mr   3249         (LCY) in Header
    // 15  2015-08-28  dde  78           Layout Customizations "PSPLineText" & "BudgetLineText"
    // 016 2016-06-16  stw  1122         Delete Obsolete IS-Service-Tier Code
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HBPPSAJobPSP.rdlc';

    Caption = 'PSA Job PSP';

    dataset
    {
        dataitem("PSA Job PSP-Header"; "PSA Job PSP-Header")
        {
            DataItemTableView = SORTING("Job No.", "Job Budget Name", "Version No.");
            RequestFilterFields = "Job No.", "Job Budget Name", "Version No.";
            column(Text001; Text001)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(Text001_________FORMAT_CurrReport_PAGENO_; Text001 + ' ' + Format(CurrReport.PageNo))
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(PSA_Job_PSP_Header__Job_No__; "Job No.")
            {
            }
            column(PSA_Job_PSP_Header_Description; Description)
            {
            }
            column(PSA_Job_PSP_Header__Description__Job__; "Description (Job)")
            {
            }
            column(PSA_Job_PSP_Header__Job_Budget_Name_; "Job Budget Name")
            {
            }
            column(PSA_Job_PSP_Header_Blocked; Blocked)
            {
            }
            column(PSA_Job_PSP_Header_Active; Active)
            {
            }
            column(PSA_Job_PSP_Header__Version_No__; "Version No.")
            {
            }
            column(Customer_Name; Customer.Name)
            {
            }
            column(Job__Bill_to_Customer_No__; Job."Bill-to Customer No.")
            {
            }
            column(Resource_Name; Resource.Name)
            {
            }
            column(Job__Person_Responsible_; Job."Person Responsible")
            {
            }
            column(PSA_Job_PSP_Header_Budgetstatus; Budgetstatus)
            {
            }
            column(FORMAT_Job_Status_; Format(Job.Status))
            {
            }
            column(ProjektstrukturplanCaption; ProjektstrukturplanCaptionLbl)
            {
            }
            column(PSA_Job_PSP_Header_ActiveCaption; FieldCaption(Active))
            {
            }
            column(PSA_Job_PSP_Header_BlockedCaption; FieldCaption(Blocked))
            {
            }
            column(PSA_Job_PSP_Header__Job_Budget_Name_Caption; FieldCaption("Job Budget Name"))
            {
            }
            column(PSA_Job_PSP_Header__Job_No__Caption; PSA_Job_PSP_Header__Job_No__CaptionLbl)
            {
            }
            column(PSA_Job_PSP_Header__Version_No__Caption; FieldCaption("Version No."))
            {
            }
            column(Job__Bill_to_Customer_No__Caption; Job__Bill_to_Customer_No__CaptionLbl)
            {
            }
            column(Job__Person_Responsible_Caption; Job__Person_Responsible_CaptionLbl)
            {
            }
            column(PSA_Job_PSP_Header_BudgetstatusCaption; FieldCaption(Budgetstatus))
            {
            }
            dataitem("PSA Job PSP Line"; "PSA Job PSP Line")
            {
                CalcFields = "Subtotal Total Qty.";
                DataItemLink = "Job No." = FIELD("Job No."), "Job Budget Name" = FIELD("Job Budget Name"), "Version No." = FIELD("Version No.");
                DataItemTableView = SORTING("Job No.", "Job Budget Name", "Version No.", "Line No.") ORDER(Ascending);
                column(ShowBudgetLines; ShowBudgetLines)
                {
                }
                column(ShowLedgerEntries; ShowLedgerEntries)
                {
                }
                column(PSA_Job_PSP_Line__Position_No__; "Position No.")
                {
                }
                column(PSA_Job_PSP_Line__Starting_Date_; "Starting Date")
                {
                }
                column(IndentStr_Description; IndentStr + Description)
                {
                }
                column(PSA_Job_PSP_Line__Work_Status_; "Work Status")
                {
                }
                column(PSA_Job_PSP_Line__Ending_date_; "Ending Date")
                {
                }
                column(BeginEndTotal; TypeOptionString)
                {
                }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Price_; "PSA Job PSP Line"."Subtotal Total Price (LCY)")
                {
                }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Cost_; "PSA Job PSP Line"."Subtotal Total Cost")
                {
                }
                column(IndentStr_Description_Control102; IndentStr + Description)
                {
                }
                column(PSA_Job_PSP_Line__Starting_Date__Control103; "Starting Date")
                {
                }
                column(PSA_Job_PSP_Line__Position_No___Control107; "Position No.")
                {
                }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600005; "Ending Date")
                {
                }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600015; "Work Status")
                {
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Qty__; "Subtotal Total Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Sales_Qty__; "Subtotal Total Sales Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Position_No___Control5; "Position No.")
                {
                }
                column(PSA_Job_PSP_Line__Starting_Date__Control17; "Starting Date")
                {
                }
                column(IndentStr_Description_Control23; IndentStr + Description)
                {
                }
                column(PSA_Job_PSP_Line_Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Total_Cost_; "Total Cost (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Total_Price_; "Total Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Unit_Cost_; "Unit Cost (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Unit_Price_; "Unit Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600006; "Ending Date")
                {
                }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600016; "Work Status")
                {
                }
                column(PSA_Job_PSP_Line__Unit_of_Measure_Code_; "Unit of Measure Code")
                {
                }
                column(PSA_Job_PSP_Line__Sales_Quantity_; "Invoicing Quantity")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__SalesUnit_of_Measure_Code_; "Invoicing Unit of Measure Code")
                {
                }
                column(PSA_Job_PSP_Line__Position_No___Control91; "Position No.")
                {
                }
                column(PSA_Job_PSP_Line__Starting_Date__Control95; "Starting Date")
                {
                }
                column(IndentStr_Description_Control96; IndentStr + Description)
                {
                }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600007; "Ending Date")
                {
                }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600017; "Work Status")
                {
                }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Price__Control108; "PSA Job PSP Line"."Subtotal Total Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Cost__Control109; "PSA Job PSP Line"."Subtotal Total Cost")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Qty___Control110; "Subtotal Total Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(IndentStr_Description_Control111; IndentStr + Description)
                {
                }
                column(PSA_Job_PSP_Line__Starting_Date__Control112; "Starting Date")
                {
                }
                column(PSA_Job_PSP_Line__Position_No___Control116; "Position No.")
                {
                }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600008; "Ending Date")
                {
                }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600018; "Work Status")
                {
                }
                column(PSA_Job_PSP_Line__Unit_of_Measure_Code__Control1109600023; "Unit of Measure Code")
                {
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Sales_Qty___Control1113300004; "Subtotal Total Sales Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Position_No___Control5Caption; PSA_Job_PSP_Line__Position_No___Control5CaptionLbl)
                {
                }
                column(Start_datumCaption; Start_datumCaptionLbl)
                {
                }
                column(BeschreibungCaption; BeschreibungCaptionLbl)
                {
                }
                column(PSA_Job_PSP_Line_QuantityCaption; FieldCaption(Quantity))
                {
                }
                column(Einstands_betragCaption; Einstands_betragCaptionLbl)
                {
                }
                column(Verkaufs_betragCaption; Verkaufs_betragCaptionLbl)
                {
                }
                column(Einstands_preisCaption; Einstands_preisCaptionLbl)
                {
                }
                column(VK__PreisCaption; VK__PreisCaptionLbl)
                {
                }
                column(EnddatumCaption; EnddatumCaptionLbl)
                {
                }
                column(ArbeitsstatusCaption; ArbeitsstatusCaptionLbl)
                {
                }
                column(PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption; PSA_Job_Budget_Line__Unit_of_Measure_Code_CaptionLbl)
                {
                }
                column(Verkaufs__mengeCaption; Verkaufs__mengeCaptionLbl)
                {
                }
                column(Verkaufs__einheitencodeCaption; Verkaufs__einheitencodeCaptionLbl)
                {
                }
                column(PSA_Job_PSP_Line__Position_No__Caption; FieldCaption("Position No."))
                {
                }
                column(Verkaufs_betragCaption_Control36; Verkaufs_betragCaption_Control36Lbl)
                {
                }
                column(Einstands_preisCaption_Control64; Einstands_preisCaption_Control64Lbl)
                {
                }
                column(Einstands_betragCaption_Control34; Einstands_betragCaption_Control34Lbl)
                {
                }
                column(PSA_Job_PSP_Line_QuantityCaption_Control70; FieldCaption(Quantity))
                {
                }
                column(Start_datumCaption_Control54; Start_datumCaption_Control54Lbl)
                {
                }
                column(VK__PreisCaption_Control81; VK__PreisCaption_Control81Lbl)
                {
                }
                column(BeschreibungCaption_Control56; BeschreibungCaption_Control56Lbl)
                {
                }
                column(EnddatumCaption_Control1109600003; EnddatumCaption_Control1109600003Lbl)
                {
                }
                column(ArbeitsstatusCaption_Control1109600012; ArbeitsstatusCaption_Control1109600012Lbl)
                {
                }
                column(PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021; PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021Lbl)
                {
                }
                column(PSA_Job_Budget_Line__No__Caption; "PSA Job Budget Line".FieldCaption("No."))
                {
                }
                column(PSA_Job_Budget_Line_TypeCaption; "PSA Job Budget Line".FieldCaption(Type))
                {
                }
                column(Verkaufs__mengeCaption_Control1113300001; Verkaufs__mengeCaption_Control1113300001Lbl)
                {
                }
                column(Verkaufs__einheitencodeCaption_Control1140002; Verkaufs__einheitencodeCaption_Control1140002Lbl)
                {
                }
                column(PSA_Job_PSP_Line_Job_No_; "Job No.")
                {
                }
                column(PSA_Job_PSP_Line_Job_Budget_Name; "Job Budget Name")
                {
                }
                column(PSA_Job_PSP_Line_Version_No_; "Version No.")
                {
                }
                column(PSA_Job_PSP_Line_Line_No_; "Line No.")
                {
                }
                dataitem("PSP Job Text Line"; "PSP Job Text Line")
                {
                    DataItemLink = "Job No." = FIELD("Job No."), "Version No." = FIELD("Version No."), "Table Line" = FIELD("Line No.");
                    DataItemTableView = SORTING("Table Name", "Job No.", "Job Budget Name", "Version No.", "Table Line", "Budget Line No.", Position, "Line No.") ORDER(Ascending) WHERE("Table Name" = CONST("PSA Job PSP Line"));
                    column(PSPJobTextLine_TableName; "Table Name")
                    {
                    }
                    column(PSPJobTextLine_JobNo; "Job No.")
                    {
                    }
                    column(PSPJobTextLine_JobBudgetName; "Job Budget Name")
                    {
                    }
                    column(PSPJobTextLine_VersionNo_; "Version No.")
                    {
                    }
                    column(PSPJobTextLine_TableLine; "Table Line")
                    {
                    }
                    column(PSPJobTextLine_BudgetlineNo; "Budget Line No.")
                    {
                    }
                    column(PSPJobTextLine_Type; Position)
                    {
                    }
                    column(PSPJobTextLine_LineNo; "Line No.")
                    {
                    }
                    column(PSPJobTextLine_Text; IndentStr + Text)
                    {
                    }
                    column(PSPJobTextLine_BeginningText; BeginningTextPSPLine)
                    {
                    }
                    column(PSPJobTextLine_EndingText; EndingTextPSPLine)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if Position = Position::"Beginning Text" then begin
                            BeginningTextPSPLine := true;
                            EndingTextPSPLine := false;
                        end else begin
                            BeginningTextPSPLine := false;
                            EndingTextPSPLine := true;
                        end;
                    end;
                }
                dataitem("PSA Job Budget Line"; "PSA Job Budget Line")
                {
                    DataItemLink = "Job No." = FIELD("Job No."), "Job Budget Name" = FIELD("Job Budget Name"), "Version No." = FIELD("Version No."), "PSP Line No." = FIELD("Line No.");
                    DataItemTableView = SORTING("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.");
                    column(PSAJobBudgetLine_JobNo_; "Job No.")
                    {
                    }
                    column(PSAJobBudgetLine_JobBudgetName; "Job Budget Name")
                    {
                    }
                    column(PSAJobBudgetLine_VersionNo; "Version No.")
                    {
                    }
                    column(PSAJobBudgetLine_PSPLineNo; "PSP Line No.")
                    {
                    }
                    column(PSAJobBudgetLine_LineNo; "Line No.")
                    {
                    }
                    column(BudgetzeilenCaption; BudgetzeilenCaptionLbl)
                    {
                    }
                    column(PSAJobBudgetLine_Quantity; Quantity)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_UnitCostLCY; "Unit Cost (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_TotalCostLCY; "Total Cost (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_Unit_PriceLCY; "Unit Price (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_TotalPriceLCY; "Total Price (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_Description; IndentStr + Description)
                    {
                    }
                    column(PSAJobBudgetLine_StartingDate; "Starting Date")
                    {
                    }
                    column(PSAJobBudgetLine_EndingDate; "Ending Date")
                    {
                    }
                    column(PSAJobBudgetLine_UnitOfMeasureCode; "Unit of Measure Code")
                    {
                    }
                    column(PSAJobBudgetLine_No; "No.")
                    {
                    }
                    column(PSAJobBudgetLine_Type; Type)
                    {
                    }
                    column(PSAJobBudgetLine_SalesQuantity; "Invoicing Quantity")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_SalesUnitOfMeasureCode; "Invoicing Unit of Measure Code")
                    {
                    }
                    column(PSAJobPSPLine_TotalCostBudget; "PSA Job PSP Line"."Total Cost (Budget LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobPSPLine_TotalPriceBudget; "PSA Job PSP Line"."Total Price (Budget LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    dataitem(BudgetLineText; "PSP Job Text Line")
                    {
                        DataItemLink = "Job No." = FIELD("Job No."), "Job Budget Name" = FIELD("Job Budget Name"), "Version No." = FIELD("Version No."), "Table Line" = FIELD("PSP Line No."), "Budget Line No." = FIELD("Line No.");
                        DataItemTableView = SORTING("Table Name", "Job No.", "Job Budget Name", "Version No.", "Table Line", "Budget Line No.", Position, "Line No.") WHERE("Table Name" = CONST("PSA Job Budgetline"));
                        column(BudgetLineText_TableName; "Table Name")
                        {
                        }
                        column(BudgetLineText_No_; "Job No.")
                        {
                        }
                        column(BudgetLineText_JobBudgetName; "Job Budget Name")
                        {
                        }
                        column(BudgetLineText_VersionNo; "Version No.")
                        {
                        }
                        column(BudgetLineText_TableLine; "Table Line")
                        {
                        }
                        column(BudgetLineText_BudgetlineNo; "Budget Line No.")
                        {
                        }
                        column(BudgetLineText_Type; Position)
                        {
                        }
                        column(BudgetLineText_LineNo; "Line No.")
                        {
                        }
                        column(BudgetLineText_Text; IndentStr + Text)
                        {
                        }
                        column(BudgetLineText_BeginningText; BeginningTextBudgetLine)
                        {
                        }
                        column(BudgetLineText_EndingText; EndingTextBudgetLine)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Position = Position::"Beginning Text" then begin
                                BeginningTextBudgetLine := true;
                                EndingTextBudgetLine := false;
                            end else begin
                                BeginningTextBudgetLine := false;
                                EndingTextBudgetLine := true;
                            end;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        "PSA Job PSP Line".CalcFields("Total Cost (Budget LCY)", "Total Price (Budget LCY)");
                    end;
                }
                dataitem("Job Ledger Entry"; "Job Ledger Entry")
                {
                    DataItemLink = "Job No." = FIELD("Job No."), "Work Package Code" = FIELD("No."), "Posting Date" = FIELD("Date Filter"), "Phase Code" = FIELD("Phase Code"), "Task Code" = FIELD("Task Code"), "Step Code" = FIELD("Step Code");
                    DataItemTableView = SORTING("Job No.", "Entry Type", "Posting Date", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Budget Line No.") WHERE("Entry Type" = CONST(Usage), Advance = CONST(false), "Clear unreal. Advance" = CONST(false), "Prepayment Closing" = CONST(false), "Prepayment Received/Payed" = CONST(false));
                    column(JobLedgerEntry_JobNo; "Job Ledger Entry"."Job No.")
                    {
                    }
                    column(JobLedgerEntry_TaskNo; "Job Ledger Entry"."Job Task No.")
                    {
                    }
                    column(JobLedgerEntry_WorkPackageCode; "Job Ledger Entry"."Work Package Code")
                    {
                    }
                    column(JobLedgerEntry_PhaseCode; "Job Ledger Entry"."Phase Code")
                    {
                    }
                    column(JobLedgerEntry_TaskCode; "Job Ledger Entry"."Task Code")
                    {
                    }
                    column(JobLedgerEntry_StepCode; "Job Ledger Entry"."Step Code")
                    {
                    }
                    column(JobLedgerEntry_EntryNo; "Job Ledger Entry"."Entry No.")
                    {
                    }
                    column(JobLedgerEntry_PostingDate; "Job Ledger Entry"."Posting Date")
                    {
                    }
                    column(JobLedgerEntry_DocNo; "Job Ledger Entry"."Document No.")
                    {
                    }
                    column(JobLedgerEntry_Type; "Job Ledger Entry".Type)
                    {
                    }
                    column(JobLedgerEntry_No; "Job Ledger Entry"."No.")
                    {
                    }
                    column(JobLedgerEntry_Description; "Job Ledger Entry".Description)
                    {
                    }
                    column(JobLedgerEntry_Quantity; "Job Ledger Entry".Quantity)
                    {
                    }
                    column(JobLedgerEntry_DirectUnitCostLCY; "Job Ledger Entry"."Direct Unit Cost (LCY)")
                    {
                    }
                    column(JobLedgerEntry_UnitCostLCY; "Job Ledger Entry"."Unit Cost (LCY)")
                    {
                    }
                    column(JobLedgerEntry_TotalCostLCY; "Job Ledger Entry"."Total Cost (LCY)")
                    {
                    }
                    column(JobLedgerEntry_UnitPriceLCY; "Job Ledger Entry"."Unit Price (LCY)")
                    {
                    }
                    column(JobLedgerEntry_TotalPriceLCY; "Job Ledger Entry"."Total Price (LCY)")
                    {
                    }
                    column(JobLedgerEntry_Invoiced; "Job Ledger Entry".Invoiced)
                    {
                    }
                    column(JobLedgerEntry_UPM; "Job Ledger Entry"."Unit of Measure Code")
                    {
                    }
                    column(EntryTotalCost; EntryTotalCost)
                    {
                    }
                    column(EntryTotalPrice; EntryTotalPrice)
                    {
                    }

                    trigger OnPreDataItem()
                    var
                        rJobLEntry: Record "Job Ledger Entry";
                    begin
                        rJobLEntry.SetRange("Entry Type", rJobLEntry."Entry Type"::Usage);
                        rJobLEntry.SetRange("Job No.", "PSA Job PSP Line"."Job No.");
                        rJobLEntry.SetRange("Work Package Code", "PSA Job PSP Line"."No.");
                        rJobLEntry.SetRange("Phase Code", "PSA Job PSP Line"."Phase Code");
                        rJobLEntry.SetRange("Task Code", "PSA Job PSP Line"."Task Code");
                        rJobLEntry.SetRange("Step Code", "PSA Job PSP Line"."Step Code");
                        rJobLEntry.SetRange(Advance, false);
                        rJobLEntry.SetRange("Clear unreal. Advance", false);
                        rJobLEntry.SetRange("Prepayment Closing", false);
                        rJobLEntry.SetRange("Prepayment Received/Payed", false);
                        if "PSA Job PSP Line".GetFilter("Date Filter") <> '' then
                            rJobLEntry.SetFilter("Posting Date", '%1', "PSA Job PSP Line"."Date Filter");
                        rJobLEntry.CalcSums("Total Cost (LCY)", "Total Price (LCY)");
                        EntryTotalCost := rJobLEntry."Total Cost (LCY)";
                        EntryTotalPrice := rJobLEntry."Total Price (LCY)";
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    RecordRefloc: RecordRef;
                    typeFieldRefloc: FieldRef;
                begin
                    if Indentation = 0 then
                        IndentStr := ''
                    else
                        IndentStr := PadStr(IndentStr, (Indentation - 1) * 2);

                    // START PSA017.stw
                    TypeOption := Type;
                    RecordRefloc.Open(DATABASE::"PSA Job PSP Line");
                    typeFieldRefloc := RecordRefloc.Field(FieldNo(Type)); // Type
                    TypeOptionString := SelectStr((TypeOption + 1), typeFieldRefloc.OptionString);
                    // STOP PSA017.stw
                end;

                trigger OnPreDataItem()
                begin
                    // START PSA017.stw
                    LoopCounter += 1;
                    // STOP PSA017.stw
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Subtotals.EvaluatePSPLine("PSA Job PSP-Header", false);

                if not Job.Get("PSA Job PSP-Header"."Job No.") then
                    Job.Init;
                if not Customer.Get(Job."Bill-to Customer No.") then
                    Customer.Init;

                if not Resource.Get(Job."Person Responsible") then
                    Resource.Init;
            end;

            trigger OnPreDataItem()
            begin
                // START PSA016.stw
                LoopCounter := 0;
                // STOP PSA017.stw
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(ShowBudgetLines; ShowBudgetLines)
                    {
                        Caption = 'Show Budget lines';
                    }
                    field(ShowLedgerEntries; ShowLedgerEntries)
                    {
                        Caption = 'Show Job Ledger Entries';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            ShowBudgetLines := true;
        end;
    }

    labels
    {
        JobStructurePlanLabel = 'Job Structure plan';
        PageLabel = 'Page';
    }

    var
        Text001: Label 'Page';
        Job: Record Job;
        Resource: Record Resource;
        Customer: Record Customer;
        Subtotals: Codeunit "General Functions PSA";
        ShowBudgetLines: Boolean;
        IndentStr: Text[30];
        LoopCounter: Integer;
        TypeOption: Integer;
        TypeOptionString: Text[1024];
        ProjektstrukturplanCaptionLbl: Label 'Job Structure plan';
        PSA_Job_PSP_Header__Job_No__CaptionLbl: Label 'Job';
        Job__Bill_to_Customer_No__CaptionLbl: Label 'Customer';
        Job__Person_Responsible_CaptionLbl: Label 'Person Responsible';
        PSA_Job_PSP_Line__Position_No___Control5CaptionLbl: Label 'Pos. No.';
        Start_datumCaptionLbl: Label 'Starting Date';
        BeschreibungCaptionLbl: Label 'Description';
        Einstands_betragCaptionLbl: Label 'Total      Cost';
        Verkaufs_betragCaptionLbl: Label 'Total Price (LCY)';
        Einstands_preisCaptionLbl: Label 'Unit      Cost';
        VK__PreisCaptionLbl: Label 'Unit Price (LCY)';
        EnddatumCaptionLbl: Label 'Ending Date';
        ArbeitsstatusCaptionLbl: Label 'Work Status';
        PSA_Job_Budget_Line__Unit_of_Measure_Code_CaptionLbl: Label 'Unit of Measure Code';
        Verkaufs__mengeCaptionLbl: Label 'Sales Qty.';
        Verkaufs__einheitencodeCaptionLbl: Label 'Sales Unit of Measure Code';
        Verkaufs_betragCaption_Control36Lbl: Label 'Total Price MW)';
        Einstands_preisCaption_Control64Lbl: Label 'Unit      Cost';
        Einstands_betragCaption_Control34Lbl: Label 'Total      Cost';
        Start_datumCaption_Control54Lbl: Label 'Starting Date';
        VK__PreisCaption_Control81Lbl: Label 'Unit Price (LCY)';
        BeschreibungCaption_Control56Lbl: Label 'Description';
        EnddatumCaption_Control1109600003Lbl: Label 'Ending Date';
        ArbeitsstatusCaption_Control1109600012Lbl: Label 'Work Status';
        PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021Lbl: Label 'Unit of Measure Code';
        Verkaufs__mengeCaption_Control1113300001Lbl: Label 'Sales Qty.';
        Verkaufs__einheitencodeCaption_Control1140002Lbl: Label 'Sales Unit of Measure Code';
        BudgetzeilenCaptionLbl: Label 'Budget lines';
        BeginningTextPSPLine: Boolean;
        EndingTextPSPLine: Boolean;
        BeginningTextBudgetLine: Boolean;
        EndingTextBudgetLine: Boolean;
        EntryTotalCost: Decimal;
        EntryTotalPrice: Decimal;
        ShowLedgerEntries: Boolean;
}

