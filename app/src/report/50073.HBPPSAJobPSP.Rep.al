report 50073 "HISHBP PSA Job PSP"
{
    ApplicationArea = All;
    Caption = 'HBP PSA Job PSP';
    // ToDo HIS: Check if Object still needed
    ObsoleteState = Pending;
    ObsoleteReason = 'Unused Hörmann Bauplan?';
    ObsoleteTag = '25.5';
    UsageCategory = None;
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
            column(Job__Bill_to_Customer_No__; Job."Bill-to Customer No.") { }
            column(Job__Person_Responsible_; Job."Person Responsible") { }
            column(PSA_Job_PSP_Header__Description__Job__; "Description (Job)") { }
            column(PSA_Job_PSP_Header__Job_Budget_Name_; "Job Budget Name") { IncludeCaption = true; }
            column(PSA_Job_PSP_Header__Job_No__; "Job No.") { }
            column(PSA_Job_PSP_Header__Version_No__; "Version No.") { IncludeCaption = True; }
            column(PSA_Job_PSP_Header_Active; Active) { IncludeCaption = true; }
            column(PSA_Job_PSP_Header_Blocked; Blocked) { IncludeCaption = true; }
            column(PSA_Job_PSP_Header_Budgetstatus; Budgetstatus) { IncludeCaption = true; }
            column(PSA_Job_PSP_Header_Description; Description) { }
            column(Resource_Name; Resource.Name) { }
            dataitem("PSA Job PSP Line"; KVSPSAJobPSPLine)
            {
                CalcFields = "Subtotal Total Qty.";
                DataItemLink = "Job No." = field("Job No."), "Job Budget Name" = field("Job Budget Name"), "Version No." = field("Version No.");
                DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.", "Line No.") order(ascending);
                column(BeginEndTotal; TypeOptionString) { }
                column(IndentStr_Description; IndentStr + Description) { }
                column(PSA_Job_Budget_Line_TypeCaption; "PSA Job Budget Line".FieldCaption(Type)) { }
                column(PSA_Job_PSP_Line__Ending_date_; "Ending Date") { }
                column(PSA_Job_PSP_Line__Position_No__; "Position No.") { IncludeCaption = true; }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Cost_; "PSA Job PSP Line"."Subtotal Total Cost") { }
                column(PSA_Job_PSP_Line__PSA_Job_PSP_Line___Subtotal_Total_Price_; "PSA Job PSP Line"."Subtotal Total Price (LCY)") { }
                column(PSA_Job_PSP_Line__Sales_Quantity_; "Invoicing Quantity")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__SalesUnit_of_Measure_Code_; KVSPSAInvoicUnitOfMeasureCode) { }
                column(PSA_Job_PSP_Line__Starting_Date_; "Starting Date") { }
                column(PSA_Job_PSP_Line__Subtotal_Total_Qty__; "Subtotal Total Qty.")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Subtotal_Total_Sales_Qty__; "Subtotal Total Sales Qty.")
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
                column(PSA_Job_PSP_Line__Unit_Price_; "Unit Price (LCY)")
                {
                    DecimalPlaces = 0 : 2;
                }
                column(PSA_Job_PSP_Line__Work_Status_; "Work Status") { }
                column(PSA_Job_PSP_Line_Job_Budget_Name; "Job Budget Name") { }
                column(PSA_Job_PSP_Line_Job_No_; "Job No.") { }
                column(PSA_Job_PSP_Line_Line_No_; "Line No.") { }
                column(PSA_Job_PSP_Line_Quantity; Quantity)
                {
                    DecimalPlaces = 0 : 2;
                    IncludeCaption = true;
                }

                column(PSA_Job_PSP_Line_Version_No_; "Version No.") { }
                column(ShowBudgetLines; ShowBudgetLines) { }
                column(ShowLedgerEntries; ShowLedgerEntries) { }
                dataitem("PSP Job Text Line"; "KVSPSAPSP Job Text Line")
                {
                    DataItemLink = "Job No." = field("Job No."), "Version No." = field("Version No."), "Table Line" = field("Line No.");
                    DataItemTableView = sorting("Table Name", "Job No.", "Job Budget Name", "Version No.", "Table Line", "Budget Line No.", Position, "Line No.") order(ascending) where("Table Name" = const(KVSPSAJobPSPLine));
                    column(PSPJobTextLine_BeginningText; BeginningTextPSPLine) { }
                    column(PSPJobTextLine_EndingText; EndingTextPSPLine) { }
                    column(PSPJobTextLine_JobNo; "Job No.") { }
                    column(PSPJobTextLine_LineNo; "Line No.") { }
                    column(PSPJobTextLine_TableLine; "Table Line") { }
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
                    column(PSAJobBudgetLine_Description; IndentStr + Description) { }
                    column(PSAJobBudgetLine_EndingDate; "Ending Date") { }
                    column(PSAJobBudgetLine_JobBudgetName; "Job Budget Name") { }
                    column(PSAJobBudgetLine_JobNo_; "Job No.") { }
                    column(PSAJobBudgetLine_LineNo; "Line No.") { }
                    column(PSAJobBudgetLine_No; "No.") { IncludeCaption = true; }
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
                        column(BudgetLineText_EndingText; EndingTextBudgetLine) { }
                        column(BudgetLineText_LineNo; "Line No.") { }
                        column(BudgetLineText_No_; "Job No.") { }
                        column(BudgetLineText_Text; IndentStr + Text) { }
                        column(BudgetLineText_Type; Position) { }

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
                    column(JobLedgerEntry_EntryNo; "Job Ledger Entry"."Entry No.") { }
                    column(JobLedgerEntry_JobNo; "Job Ledger Entry"."Job No.") { }
                    column(JobLedgerEntry_No; "Job Ledger Entry"."No.") { }
                    column(JobLedgerEntry_PostingDate; "Job Ledger Entry"."Posting Date") { }
                    column(JobLedgerEntry_Quantity; "Job Ledger Entry".Quantity) { }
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
#pragma warning disable AA0139
                        IndentStr := PadStr(IndentStr, (Indentation - 1) * 2);
#pragma warning restore AA0139

                    TypeOption := Type;
                    RecordRefloc.Open(Database::KVSPSAJobPSPLine);
                    typeFieldRefloc := RecordRefloc.Field(FieldNo(Type)); // Type
#pragma warning disable AA0139
                    TypeOptionString := SelectStr((TypeOption + 1), typeFieldRefloc.OptionMembers())
#pragma warning restore AA0139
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
                    field(ShowBudgetLinesFld; ShowBudgetLines)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Budget lines';
                    }
                    field(ShowLedgerEntriesFld; ShowLedgerEntries)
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
        ArbeitsstatusCaptionLbl = 'Work Status';
        BeschreibungCaptionLbl = 'Description';
        BudgetzeilenCaptionLbl = 'Budget lines';
        Einstands_betragCaptionLbl = 'Total      Cost';
        Einstands_preisCaptionLbl = 'Unit      Cost';
        EnddatumCaptionLbl = 'Ending Date';
        Job__Bill_to_Customer_No__CaptionLbl = 'Customer';
        Job__Person_Responsible_CaptionLbl = 'Person Responsible';
        PSA_Job_Budget_Line__Unit_of_Measure_Code_CaptionLbl = 'Unit of Measure Code';
        PSA_Job_PSP_Header__Job_No__CaptionLbl = 'Job';
        PSA_Job_PSP_Line__Position_No___Control5CaptionLbl = 'Pos. No.';
        Start_datumCaptionLbl = 'Starting Date';
        Verkaufs__einheitencodeCaptionLbl = 'Sales Unit of Measure Code';
        Verkaufs__mengeCaptionLbl = 'Sales Qty.';
        Verkaufs_betragCaptionLbl = 'Total Price (LCY)';
        VK__PreisCaptionLbl = 'Unit Price (LCY)';
    }

    var
        Customer: Record Customer;
        Job: Record Job;
        Resource: Record Resource;
        BeginningTextBudgetLine, BeginningTextPSPLine, EndingTextBudgetLine, EndingTextPSPLine : Boolean;
        ShowBudgetLines, ShowLedgerEntries : Boolean;
        EntryTotalCost, EntryTotalPrice : Decimal;
        TypeOption: Integer;

        IndentStr: Text[30];
        TypeOptionString: Text[1024];
}
