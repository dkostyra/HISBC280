page 50063 "HISGuarantee Statement List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //     2022-02-09  mfe     1596         add FilePlan
    //                 TEN                  Continia Files Factbox
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Guarantee Statement List';
    CardPageID = "Guarantee Statement Card";
    Editable = false;
    PageType = List;
    SourceTable = "Guarantee Statement";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Type; Type)
                {
                }
                field("Job No."; "Job No.")
                {
                }
                field("Cust. Vend. No."; "Cust. Vend. No.")
                {
                }
                field("Cust. Vend. Name"; "Cust. Vend. Name")
                {
                }
                field("Guarantee Number"; "Guarantee Number")
                {
                }
                field("Guarantor Name"; "Guarantor Name")
                {
                }
                field(Guarantor; Guarantor)
                {
                }
                field("Guarantee Type"; "Guarantee Type")
                {
                }
                field("Correspondence Type"; "Correspondence Type")
                {
                }
                field(Consumption; Consumption)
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
                field(Status; Status)
                {
                }
            }
        }
        area(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
            }
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS Visible TRUE';
                Visible = true;
            }
            systempart(Control50028; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        // START ECM001.stw
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // STOP ECM001.stw
    end;

    trigger OnOpenPage()
    var
        ECMManagementLoc: Codeunit "ECM Management";
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Guarantee Statement", 2);
        // STOP ECM001.stw
        // Start KVS001.TEN
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC then begin
            CurrPage.DocumentFilesFactbox.PAGE.SetDocument(DATABASE::"Guarantee Statement", 0, "No.", 0, false);
        end;
        // Stop KVS001.TEN
    end;

    var
        FilePlanActive: Boolean;
        GeneralLib: Codeunit "General Lib";
}

