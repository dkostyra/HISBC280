// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-09  AnMa    200184738   neu erstellt, TMP EK-Preise in PSPBudgetzeile setzen
report 50015 "TMPSetPurchPrice PSPBudgetLine"
{
    ApplicationArea = All;
    Caption = 'TMP Set Purch. Price PSP Line';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(KVSPSAJobBudgetLine; "KVSPSA Job Budget Line")
        {
            DataItemTableView = sorting("Job No.", "No.", Type, Active, PSPLineWorkStatus, "Starting Date", "Ending Date");
            RequestFilterFields = "Job No.";

            trigger OnAfterGetRecord()
            var
                PSPHeader: Record "KVSPSAJobPSPHeader";
                PriceListLine: Record "Price List Line";
            begin
                PSPHeader.get(KVSPSAJobBudgetLine."Job No.", KVSPSAJobBudgetLine."Job Budget Name", KVSPSAJobBudgetLine."Version No.");
                if not PSPHeader.Blocked then begin
                    PriceListLine.Setrange("Asset Type", PriceListLine."Asset Type"::"Resource Group");
                    PriceListLine.Setrange("Asset No.", KVSPSAJobBudgetLine."No.");
                    PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
                    PriceListLine.SetRange(Status, PriceListLine.Status::Active);
                    PriceListLine.SetRange("Unit of Measure Code", KVSPSAJobBudgetLine."Unit of Measure Code");
                    PriceListLine.SetFilter("Starting Date", '<=%1|%2', Today, 0D);
                    PriceListLine.SetFilter("Ending Date", '>=%1|%2', Today, 0D);
                    if PriceListLine.FindLast() then begin
                        KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", PriceListLine."Direct Unit Cost");
                        KVSPSAJobBudgetLine.Modify(true);
                    end;
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}