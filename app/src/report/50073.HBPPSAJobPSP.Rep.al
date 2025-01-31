report 50073 "HISHBP PSA Job PSP"
{
    ApplicationArea = All;
    Caption = 'HBP PSA Job PSP';
    // ToDo HIS: Check if Object still needed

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

    dataset
    {
        dataitem("PSA Job PSP-Header"; KVSPSAJobPSPHeader)
        {
            DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.");
            RequestFilterFields = "Job No.", "Job Budget Name", "Version No.";
            column(COMPANYNAME; CompanyName) { }
            column(Customer_Name; Customer.Name) { }
            column(FORMAT_Job_Status_; Format(Job.Status)) { }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4)) { }
            column(Job__Bill_to_Customer_No__; Job."Bill-to Customer No.") { }
            column(Job__Bill_to_Customer_No__Caption; Job__Bill_to_Customer_No__CaptionLbl) { }
            column(Job__Person_Responsible_; Job."Person Responsible") { }
            column(Job__Person_Responsible_Caption; Job__Person_Responsible_CaptionLbl) { }
            column(ProjektstrukturplanCaption; ProjektstrukturplanCaptionLbl) { }
            column(PSA_Job_PSP_Header__Description__Job__; "Description (Job)") { }
            column(PSA_Job_PSP_Header__Job_Budget_Name_; "Job Budget Name") { }
            column(PSA_Job_PSP_Header__Job_Budget_Name_Caption; FieldCaption("Job Budget Name")) { }
            column(PSA_Job_PSP_Header__Job_No__; "Job No.") { }
            column(PSA_Job_PSP_Header__Job_No__Caption; PSA_Job_PSP_Header__Job_No__CaptionLbl) { }
            column(PSA_Job_PSP_Header__Version_No__; "Version No.") { }
            column(PSA_Job_PSP_Header__Version_No__Caption; FieldCaption("Version No.")) { }
            column(PSA_Job_PSP_Header_Active; Active) { }
            column(PSA_Job_PSP_Header_ActiveCaption; FieldCaption(Active)) { }
            column(PSA_Job_PSP_Header_Blocked; Blocked) { }
            column(PSA_Job_PSP_Header_BlockedCaption; FieldCaption(Blocked)) { }
            column(PSA_Job_PSP_Header_Budgetstatus; Budgetstatus) { }
            column(PSA_Job_PSP_Header_BudgetstatusCaption; FieldCaption(Budgetstatus)) { }
            column(PSA_Job_PSP_Header_Description; Description) { }
            column(Resource_Name; Resource.Name) { }
            column(Text001; Text001) { }
            column(Text001_________FORMAT_CurrReport_PAGENO_; Text001 + ' ' + Format(CurrReport.PageNo())) { }
            dataitem("PSA Job PSP Line"; KVSPSAJobPSPLine)
            {
                CalcFields = "Subtotal Total Qty.";
                DataItemLink = "Job No." = field("Job No."), "Job Budget Name" = field("Job Budget Name"), "Version No." = field("Version No.");
                DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.", "Line No.") order(ascending);
                column(ArbeitsstatusCaption; ArbeitsstatusCaptionLbl) { }
                column(ArbeitsstatusCaption_Control1109600012; ArbeitsstatusCaption_Control1109600012Lbl) { }
                column(BeginEndTotal; TypeOptionString) { }
                column(BeschreibungCaption; BeschreibungCaptionLbl) { }
                column(BeschreibungCaption_Control56; BeschreibungCaption_Control56Lbl) { }
                column(Einstands_betragCaption; Einstands_betragCaptionLbl) { }
                column(Einstands_betragCaption_Control34; Einstands_betragCaption_Control34Lbl) { }
                column(Einstands_preisCaption; Einstands_preisCaptionLbl) { }
                column(Einstands_preisCaption_Control64; Einstands_preisCaption_Control64Lbl) { }
                column(EnddatumCaption; EnddatumCaptionLbl) { }
                column(EnddatumCaption_Control1109600003; EnddatumCaption_Control1109600003Lbl) { }
                column(IndentStr_Description; IndentStr + Description) { }
                column(IndentStr_Description_Control23; IndentStr + Description) { }
                column(IndentStr_Description_Control96; IndentStr + Description) { }
                column(IndentStr_Description_Control102; IndentStr + Description) { }
                column(IndentStr_Description_Control111; IndentStr + Description) { }
                column(PSA_Job_Budget_Line__No__Caption; "PSA Job Budget Line".FieldCaption("No.")) { }
                column(PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption; PSA_Job_Budget_Line__Unit_of_Measure_Code_CaptionLbl) { }
                column(PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021; PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021Lbl) { }
                column(PSA_Job_Budget_Line_TypeCaption; "PSA Job Budget Line".FieldCaption(Type)) { }
                column(PSA_Job_PSP_Line__Ending_date_; "Ending Date") { }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600005; "Ending Date") { }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600006; "Ending Date") { }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600007; "Ending Date") { }
                column(PSA_Job_PSP_Line__Ending_date__Control1109600008; "Ending Date") { }
                column(PSA_Job_PSP_Line__Position_No__; "Position No.") { }
                column(PSA_Job_PSP_Line__Position_No___Control5; "Position No.") { }
                column(PSA_Job_PSP_Line__Position_No___Control5Caption; PSA_Job_PSP_Line__Position_No___Control5CaptionLbl) { }
                column(PSA_Job_PSP_Line__Position_No___Control91; "Position No.") { }
                column(PSA_Job_PSP_Line__Position_No___Control107; "Position No.") { }
                column(PSA_Job_PSP_Line__Position_No___Control116; "Position No.") { }
                column(PSA_Job_PSP_Line__Position_No__Caption; FieldCaption("Position No.")) { }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Cost_; "PSA Job PSP Line"."Subtotal Total Cost") { }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Cost__Control109; "PSA Job PSP Line"."Subtotal Total Cost")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Price_; "PSA Job PSP Line"."Subtotal Total Price (LCY)") { }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Price__Control108; "PSA Job PSP Line"."Subtotal Total Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Sales_Quantity_; "Invoicing Quantity")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__SalesUnit_of_Measure_Code_; KVSPSAInvoicUnitOfMeasureCode) { }
                column(PSA_Job_PSP_Line__Starting_Date_; "Starting Date") { }
                column(PSA_Job_PSP_Line__Starting_Date__Control17; "Starting Date") { }
                column(PSA_Job_PSP_Line__Starting_Date__Control95; "Starting Date") { }
                column(PSA_Job_PSP_Line__Starting_Date__Control103; "Starting Date") { }
                column(PSA_Job_PSP_Line__Starting_Date__Control112; "Starting Date") { }
                column(PSA_Job_PSP_Line__Subtotal_Total_Qty__; "Subtotal Total Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Qty___Control110; "Subtotal Total Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Sales_Qty__; "Subtotal Total Sales Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Sales_Qty___Control1113300004; "Subtotal Total Sales Qty.")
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
                column(PSA_Job_PSP_Line__Unit_of_Measure_Code_; "Unit of Measure Code") { }
                column(PSA_Job_PSP_Line__Unit_of_Measure_Code__Control1109600023; "Unit of Measure Code") { }
                column(PSA_Job_PSP_Line__Unit_Price_; "Unit Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Work_Status_; "Work Status") { }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600015; "Work Status") { }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600016; "Work Status") { }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600017; "Work Status") { }
                column(PSA_Job_PSP_Line__Work_Status__Control1109600018; "Work Status") { }
                column(PSA_Job_PSP_Line_Job_Budget_Name; "Job Budget Name") { }
                column(PSA_Job_PSP_Line_Job_No_; "Job No.") { }
                column(PSA_Job_PSP_Line_Line_No_; "Line No.") { }
                column(PSA_Job_PSP_Line_Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line_QuantityCaption; FieldCaption(Quantity)) { }
                column(PSA_Job_PSP_Line_QuantityCaption_Control70; FieldCaption(Quantity)) { }
                column(PSA_Job_PSP_Line_Version_No_; "Version No.") { }
                column(ShowBudgetLines; ShowBudgetLines) { }
                column(ShowLedgerEntries; ShowLedgerEntries) { }
                column(Start_datumCaption; Start_datumCaptionLbl) { }
                column(Start_datumCaption_Control54; Start_datumCaption_Control54Lbl) { }
                column(Verkaufs__einheitencodeCaption; Verkaufs__einheitencodeCaptionLbl) { }
                column(Verkaufs__einheitencodeCaption_Control1140002; Verkaufs__einheitencodeCaption_Control1140002Lbl) { }
                column(Verkaufs__mengeCaption; Verkaufs__mengeCaptionLbl) { }
                column(Verkaufs__mengeCaption_Control1113300001; Verkaufs__mengeCaption_Control1113300001Lbl) { }
                column(Verkaufs_betragCaption; Verkaufs_betragCaptionLbl) { }
                column(Verkaufs_betragCaption_Control36; Verkaufs_betragCaption_Control36Lbl) { }
                column(VK__PreisCaption; VK__PreisCaptionLbl) { }
                column(VK__PreisCaption_Control81; VK__PreisCaption_Control81Lbl) { }
                dataitem("PSP Job Text Line"; "KVSPSAPSP Job Text Line")
                {
                    DataItemLink = "Job No." = field("Job No."), "Version No." = field("Version No."), "Table Line" = field("Line No.");
                    DataItemTableView = sorting("Table Name", "Job No.", "Job Budget Name", "Version No.", "Table Line", "Budget Line No.", Position, "Line No.") order(ascending) where("Table Name" = const(KVSPSAJobPSPLine));
                    column(PSPJobTextLine_BeginningText; BeginningTextPSPLine) { }
                    column(PSPJobTextLine_BudgetlineNo; "Budget Line No.") { }
                    column(PSPJobTextLine_EndingText; EndingTextPSPLine) { }
                    column(PSPJobTextLine_JobBudgetName; "Job Budget Name") { }
                    column(PSPJobTextLine_JobNo; "Job No.") { }
                    column(PSPJobTextLine_LineNo; "Line No.") { }
                    column(PSPJobTextLine_TableLine; "Table Line") { }
                    column(PSPJobTextLine_TableName; "Table Name") { }
                    column(PSPJobTextLine_Text; IndentStr + Text) { }
                    column(PSPJobTextLine_Type; Position) { }
                    column(PSPJobTextLine_VersionNo_; "Version No.") { }

                    trigger OnAfterGetRecord()
                    begin
                        if Position = Enum::KVSKBATextPosition::"Previous Text" then begin
                            BeginningTextPSPLine := true;
                            EndingTextPSPLine := false;
                        end else begin
                            BeginningTextPSPLine := false;
                            EndingTextPSPLine := true;
                        end;
                    end;
                }
                dataitem("PSA Job Budget Line"; "KVSPSA Job Budget Line")
                {
                    DataItemLink = "Job No." = field("Job No."), "Job Budget Name" = field("Job Budget Name"), "Version No." = field("Version No."), "PSP Line No." = field("Line No.");
                    DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.");
                    column(BudgetzeilenCaption; BudgetzeilenCaptionLbl) { }
                    column(PSAJobBudgetLine_Description; IndentStr + Description) { }
                    column(PSAJobBudgetLine_EndingDate; "Ending Date") { }
                    column(PSAJobBudgetLine_JobBudgetName; "Job Budget Name") { }
                    column(PSAJobBudgetLine_JobNo_; "Job No.") { }
                    column(PSAJobBudgetLine_LineNo; "Line No.") { }
                    column(PSAJobBudgetLine_No; "No.") { }
                    column(PSAJobBudgetLine_PSPLineNo; "PSP Line No.") { }
                    column(PSAJobBudgetLine_Quantity; Quantity)
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_SalesQuantity; "Invoicing Quantity")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_SalesUnitOfMeasureCode; KVSPSAInvoicUnitOfMeasureCode) { }
                    column(PSAJobBudgetLine_StartingDate; "Starting Date") { }
                    column(PSAJobBudgetLine_TotalCostLCY; "Total Cost (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_TotalPriceLCY; "Total Price (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_Type; Type) { }
                    column(PSAJobBudgetLine_Unit_PriceLCY; "Unit Price (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_UnitCostLCY; "Unit Cost (LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobBudgetLine_UnitOfMeasureCode; "Unit of Measure Code") { }
                    column(PSAJobBudgetLine_VersionNo; "Version No.") { }
                    column(PSAJobPSPLine_TotalCostBudget; "PSA Job PSP Line"."Total Cost (Budget LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    column(PSAJobPSPLine_TotalPriceBudget; "PSA Job PSP Line"."Total Price (Budget LCY)")
                    {
                        DecimalPlaces = 0 : 2;
                    }
                    dataitem(BudgetLineText; "KVSPSAPSP Job Text Line")
                    {
                        DataItemLink = "Job No." = field("Job No."), "Job Budget Name" = field("Job Budget Name"), "Version No." = field("Version No."), "Table Line" = field("PSP Line No."), "Budget Line No." = field("Line No.");
                        DataItemTableView = sorting("Table Name", "Job No.", "Job Budget Name", "Version No.", "Table Line", "Budget Line No.", Position, "Line No.") where("Table Name" = const("PSA Job Budgetline"));
                        column(BudgetLineText_BeginningText; BeginningTextBudgetLine) { }
                        column(BudgetLineText_BudgetlineNo; "Budget Line No.") { }
                        column(BudgetLineText_EndingText; EndingTextBudgetLine) { }
                        column(BudgetLineText_JobBudgetName; "Job Budget Name") { }
                        column(BudgetLineText_LineNo; "Line No.") { }
                        column(BudgetLineText_No_; "Job No.") { }
                        column(BudgetLineText_TableLine; "Table Line") { }
                        column(BudgetLineText_TableName; "Table Name") { }
                        column(BudgetLineText_Text; IndentStr + Text) { }
                        column(BudgetLineText_Type; Position) { }
                        column(BudgetLineText_VersionNo; "Version No.") { }

                        trigger OnAfterGetRecord()
                        begin
                            if Position = Enum::KVSKBATextPosition::"Previous Text" then begin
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
                    DataItemLink = "Job No." = field("Job No."), "KVSPSAWork Package Code" = field("No."), "Posting Date" = field("Date Filter"), "KVSPSAPhase Code" = field("Phase Code"), "KVSPSATask Code" = field("Task Code"), "KVSPSAStep Code" = field("Step Code");
                    DataItemTableView = sorting("Job No.", "Entry Type", "Posting Date", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.") where("Entry Type" = const(Usage), "KVSADVDeposit Code" = const(''));
                    column(EntryTotalCost; EntryTotalCost) { }
                    column(EntryTotalPrice; EntryTotalPrice) { }
                    column(JobLedgerEntry_Description; "Job Ledger Entry".Description) { }
                    column(JobLedgerEntry_DirectUnitCostLCY; "Job Ledger Entry"."Direct Unit Cost (LCY)") { }
                    column(JobLedgerEntry_DocNo; "Job Ledger Entry"."Document No.") { }
                    column(JobLedgerEntry_EntryNo; "Job Ledger Entry"."Entry No.") { }
                    column(JobLedgerEntry_Invoiced; "Job Ledger Entry".KVSPSAInvoiced) { }
                    column(JobLedgerEntry_JobNo; "Job Ledger Entry"."Job No.") { }
                    column(JobLedgerEntry_No; "Job Ledger Entry"."No.") { }
                    column(JobLedgerEntry_PhaseCode; "Job Ledger Entry"."KVSPSAPhase Code") { }
                    column(JobLedgerEntry_PostingDate; "Job Ledger Entry"."Posting Date") { }
                    column(JobLedgerEntry_Quantity; "Job Ledger Entry".Quantity) { }
                    column(JobLedgerEntry_StepCode; "Job Ledger Entry"."KVSPSAStep Code") { }
                    column(JobLedgerEntry_TaskCode; "Job Ledger Entry"."KVSPSATask Code") { }
                    column(JobLedgerEntry_TaskNo; "Job Ledger Entry"."Job Task No.") { }
                    column(JobLedgerEntry_TotalCostLCY; "Job Ledger Entry"."Total Cost (LCY)") { }
                    column(JobLedgerEntry_TotalPriceLCY; "Job Ledger Entry"."Total Price (LCY)") { }
                    column(JobLedgerEntry_Type; "Job Ledger Entry".Type) { }
                    column(JobLedgerEntry_UnitCostLCY; "Job Ledger Entry"."Unit Cost (LCY)") { }
                    column(JobLedgerEntry_UnitPriceLCY; "Job Ledger Entry"."Unit Price (LCY)") { }
                    column(JobLedgerEntry_UPM; "Job Ledger Entry"."Unit of Measure Code") { }
                    column(JobLedgerEntry_WorkPackageCode; "Job Ledger Entry"."KVSPSAWork Package Code") { }

                    trigger OnPreDataItem()
                    var
                        rJobLEntry: Record "Job Ledger Entry";
                    begin
                        rJobLEntry.SetRange("Entry Type", rJobLEntry."Entry Type"::Usage);
                        rJobLEntry.SetRange("Job No.", "PSA Job PSP Line"."Job No.");
                        rJobLEntry.SetRange("KVSPSAWork Package Code", "PSA Job PSP Line"."No.");
                        rJobLEntry.SetRange("KVSPSAPhase Code", "PSA Job PSP Line"."Phase Code");
                        rJobLEntry.SetRange("KVSPSATask Code", "PSA Job PSP Line"."Task Code");
                        rJobLEntry.SetRange("KVSPSAStep Code", "PSA Job PSP Line"."Step Code");
                        rJobLEntry.SetRange("KVSADVDeposit Code", '');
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
                    RecordRefloc.Open(Database::KVSPSAJobPSPLine);
                    typeFieldRefloc := RecordRefloc.Field(FieldNo(Type)); // Type
                    TypeOptionString := SelectStr((TypeOption + 1), typeFieldRefloc.OptionString);
                    // STOP PSA017.stw
                end;
            }

            trigger OnAfterGetRecord()
            var
                TotallingPosNumberingMgt: Codeunit KVSPSATotallingPosNumberingMgt;
            begin
                TotallingPosNumberingMgt.FillTotallingAndPositionNumberingForPSPHeader("PSA Job PSP-Header", false);

                if not Job.Get("PSA Job PSP-Header"."Job No.") then
                    Job.Init();
                if not Customer.Get(Job."Bill-to Customer No.") then
                    Customer.Init();

                if not Resource.Get(Job."Person Responsible") then
                    Resource.Init();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(ShowBudgetLines; ShowBudgetLines)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Budget lines';
                    }
                    field(ShowLedgerEntries; ShowLedgerEntries)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Job Ledger Entries';
                    }
                }
            }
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
        Customer: Record Customer;
        Job: Record Job;
        Resource: Record Resource;
        Subtotals: Codeunit "KVSPSAGeneral Functions PSA";
        BeginningTextBudgetLine: Boolean;
        BeginningTextPSPLine: Boolean;
        EndingTextBudgetLine: Boolean;
        EndingTextPSPLine: Boolean;
        ShowBudgetLines: Boolean;
        ShowLedgerEntries: Boolean;
        EntryTotalCost: Decimal;
        EntryTotalPrice: Decimal;
        TypeOption: Integer;
        ArbeitsstatusCaption_Control1109600012Lbl: Label 'Work Status';
        ArbeitsstatusCaptionLbl: Label 'Work Status';
        BeschreibungCaption_Control56Lbl: Label 'Description';
        BeschreibungCaptionLbl: Label 'Description';
        BudgetzeilenCaptionLbl: Label 'Budget lines';
        Einstands_betragCaption_Control34Lbl: Label 'Total      Cost';
        Einstands_betragCaptionLbl: Label 'Total      Cost';
        Einstands_preisCaption_Control64Lbl: Label 'Unit      Cost';
        Einstands_preisCaptionLbl: Label 'Unit      Cost';
        EnddatumCaption_Control1109600003Lbl: Label 'Ending Date';
        EnddatumCaptionLbl: Label 'Ending Date';
        Job__Bill_to_Customer_No__CaptionLbl: Label 'Customer';
        Job__Person_Responsible_CaptionLbl: Label 'Person Responsible';
        ProjektstrukturplanCaptionLbl: Label 'Job Structure plan';
        PSA_Job_Budget_Line__Unit_of_Measure_Code_Caption_Control1109600021Lbl: Label 'Unit of Measure Code';
        PSA_Job_Budget_Line__Unit_of_Measure_Code_CaptionLbl: Label 'Unit of Measure Code';
        PSA_Job_PSP_Header__Job_No__CaptionLbl: Label 'Job';
        PSA_Job_PSP_Line__Position_No___Control5CaptionLbl: Label 'Pos. No.';
        Start_datumCaption_Control54Lbl: Label 'Starting Date';
        Start_datumCaptionLbl: Label 'Starting Date';
        Text001: Label 'Page';
        Verkaufs__einheitencodeCaption_Control1140002Lbl: Label 'Sales Unit of Measure Code';
        Verkaufs__einheitencodeCaptionLbl: Label 'Sales Unit of Measure Code';
        Verkaufs__mengeCaption_Control1113300001Lbl: Label 'Sales Qty.';
        Verkaufs__mengeCaptionLbl: Label 'Sales Qty.';
        Verkaufs_betragCaption_Control36Lbl: Label 'Total Price MW)';
        Verkaufs_betragCaptionLbl: Label 'Total Price (LCY)';
        VK__PreisCaption_Control81Lbl: Label 'Unit Price (LCY)';
        VK__PreisCaptionLbl: Label 'Unit Price (LCY)';
        IndentStr: Text[30];
        TypeOptionString: Text[1024];
}
