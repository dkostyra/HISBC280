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
                Job: Record Job;
                PSPHeader: Record "KVSPSAJobPSPHeader";
                PSPLine: Record KVSPSAJobPSPLine;
                PriceListLine: Record "Price List Line";
            begin
                // Nur korrigieren, wenn Preis = 0
                if (KVSPSAJobBudgetLine."Direct Unit Cost (LCY)" = 0) then
                    if Job.get(KVSPSAJobBudgetLine."Job No.") then
                        // Projekt darf nicht gesperrt sein
                        if Job.Blocked = Job.Blocked::" " then begin
                            // PSP Kopf darf nicht gesperrt sein
                            PSPHeader.get(KVSPSAJobBudgetLine."Job No.", KVSPSAJobBudgetLine."Job Budget Name", KVSPSAJobBudgetLine."Version No.");
                            if not PSPHeader.Blocked then
                                // PSP Zeile suchen für Filter Arbeitstypencode 
                                if PSPLine.Get(KVSPSAJobBudgetLine."Job No.", KVSPSAJobBudgetLine."Job Budget Name", KVSPSAJobBudgetLine."Version No.", KVSPSAJobBudgetLine."PSP Line No.") then begin
                                    PriceListLine.Setrange("Asset Type", PriceListLine."Asset Type"::"Resource Group");
                                    PriceListLine.Setrange("Asset No.", KVSPSAJobBudgetLine."No.");
                                    PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
                                    PriceListLine.SetRange("Work Type Code", PSPLine."Work Type Code");
                                    PriceListLine.SetRange(Status, PriceListLine.Status::Active);
                                    PriceListLine.SetRange("Unit of Measure Code", KVSPSAJobBudgetLine."Unit of Measure Code");
                                    PriceListLine.SetFilter("Starting Date", '<=%1|%2', Today, 0D);
                                    PriceListLine.SetFilter("Ending Date", '>=%1|%2', Today, 0D);
                                    if PriceListLine.FindLast() then begin
                                        if KVSPSAJobBudgetLine."Work Type Code" = '' then
                                            KVSPSAJobBudgetLine.Validate("Work Type Code", PriceListLine."Work Type Code");
                                        KVSPSAJobBudgetLine.Validate("Direct Unit Cost (LCY)", PriceListLine."Direct Unit Cost");
                                        KVSPSAJobBudgetLine.Modify(true);
                                    end;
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