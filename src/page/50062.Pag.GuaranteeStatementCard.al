page 50062 "HISGuarantee Statement Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 000 2022-02-01  TEN     1622         Guarantee Statements: added Code, added DocumentFiles FB
    // 001 2022-02-09  MFE     1596         FilePlan added
    // 002 2022-02-18  MFE     1596_01      QueryPart added
    // 003 2022-07-14  TEN                  Continia Document Factobx

    Caption = 'Guarantee Statement Card';
    CardPageID = "Guarantee Statement Card";
    PageType = Card;
    SourceTable = "Guarantee Statement";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field("Job No."; "Job No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Type; Type)
                {
                }
                field("Cust. Vend. No."; "Cust. Vend. No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Cust. Vend. Name"; "Cust. Vend. Name")
                {
                }
                field("Guarantee Number"; "Guarantee Number")
                {
                }
                field(Guarantor; Guarantor)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Guarantor Name"; "Guarantor Name")
                {
                }
                field("Guarantee Type"; "Guarantee Type")
                {
                }
                field("Correspondence Type"; "Correspondence Type")
                {
                }
                field("Order Value"; "Order Value")
                {
                }
                field("Guarantee Value"; "Guarantee Value")
                {
                }
                field("Percent of Order Value"; "Percent of Order Value")
                {
                }
                field("Begin Date"; "Begin Date")
                {
                }
                field("Duration"; Duration)
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Order No."; "Order No.")
                {
                }
                field("Work Package Code"; "Work Package Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("To-Do No."; "To-Do No.")
                {

                    trigger OnValidate()
                    var
                        JobBudgetLine: Record "PSA Job Budget Line";
                    begin
                        JobBudgetLine.SetRange("Job No.", "Job No.");
                        JobBudgetLine.SetRange("To-Do No.", "To-Do No.");

                        if JobBudgetLine.FindFirst then
                            "Work Package Code" := JobBudgetLine."Work Package Code";

                        CurrPage.Update;
                    end;
                }
                field(Consumption; Consumption)
                {
                }
                field(Status; Status)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Courier Tracking Number"; "Courier Tracking Number")
                {
                }
            }
            group(Detail)
            {
                Caption = 'Detail';
                field(Limited; Limited)
                {
                }
                field("Use attached Text"; "Use attached Text")
                {
                }
                field("Sample Text of the Insurer"; "Sample Text of the Insurer")
                {
                }
                field("Without Deposit"; "Without Deposit")
                {
                }
                field("On first request"; "On first request")
                {
                }
                field("without a reduction clause"; "without a reduction clause")
                {
                }
                field("Status changed at"; "Status changed at")
                {
                }
                field("Status changed by"; "Status changed by")
                {
                }
            }
            part(Control50028; "Guarantee ChangeLog Sub")
            {
                SubPageLink = "Primary Key Field 1 Value" = FIELD ("No.");
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'Hitlist';
                Visible = QueryActive;
            }
        }
        area(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
                Visible = true;
            }
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
            }
            systempart(Control50036; Notes)
            {
            }
            systempart(Control50037; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        // START ECM001.stw
        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        // STOP ECM001.stw
        // Start KVS002
        if QueryActive then
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
        // Stop KVS002

        // Start KVS001.TEN
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC then begin
            CurrPage.DocumentFilesFactbox.PAGE.SetDocument(DATABASE::"Guarantee Statement", 0, "No.", 0, false);
        end;
        // Stop KVS001.TEN
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // Start KVS002
        if QueryActive then
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
        // Stop KVS002
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if GetFilter(Type) in ['Vendor', 'Kreditor'] then
            Type := Type::Vendor;
        Validate("Cust. Vend. No.", GetFilter("Cust. Vend. No."));
        "Job No." := GetFilter("Job No.");
        if Type = Type::Vendor then
            "Order No." := GetFilter("Order No.");
        if Type = Type::Customer then
            Status := 1;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // Start KVS002
        if QueryActive then begin
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
            CurrPage.QueryPart.PAGE.QueryAction();
        end;
        // Stop KVS002
        exit(Steps);
        // STOP ECM001.stw
    end;

    trigger OnOpenPage()
    var
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Guarantee Statement", 2);
        QueryActive := ECMManagementLoc.ECMActive(ECMBridge.GetTableID(TableName), 1);
        // STOP ECM001.stw
    end;

    var
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        ECMBridge: Codeunit ECMBridge;
        GeneralLib: Codeunit "ECM Management";
}

