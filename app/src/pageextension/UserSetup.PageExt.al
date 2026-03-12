// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-11  AnMa    200181178   Einschränkung Änderung Fälligkeitsdatum Debitorenposten, neues Feld 

pageextension 50047 "HISUser Setup" extends "User Setup"
{
    layout
    {
        addafter("User ID")
        {
            field("HISUser Full Name"; Rec."HISUser Full Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addafter("Allow Posting To")
        {
            field("HISAllow Purch. Order Release"; Rec."HISAllow Purch. Order Release") { ApplicationArea = All; }
            field(HISAllowPurchInvoiceRelease; Rec.HISAllowPurchInvoiceRelease) { ApplicationArea = All; }
            field("HISAllow aWF To-Do deletion"; Rec."HISAllow aWF To-Do deletion") { ApplicationArea = All; }
        }
        addafter("Service Resp. Ctr. Filter")
        {
            field(HISResponsibilityCenterFilter; Rec.HISResponsibilityCenterFilter) { ApplicationArea = All; }
        }
        addafter("Time Sheet Admin.")
        {
            field("HISCost Center Filter ZDE"; Rec."HISCost Center Filter ZDE") { ApplicationArea = All; }

            field("HISAllow Job Status Change"; Rec."HISAllow Job Status Change") { ApplicationArea = All; }
            field(HISAllowJobPostingQuoteChange; Rec.HISAllowJobPostingQuoteChange) { ApplicationArea = All; }
            field("HISSAP Interface Administrator"; Rec."HISSAP Interface Administrator") { ApplicationArea = All; }
            field(HISAllowSalesPostingwoJobNo; Rec.HISAllowSalesPostingwoJobNo) { ApplicationArea = All; }
            field("HISAllowPurchPostingwoJob No."; Rec."HISAllowPurchPostingwoJob No.") { ApplicationArea = All; }
            field("HISAllow Equipment License"; Rec."HISAllow Equipment License") { ApplicationArea = All; }
            field("HISAllow Equipment OccSafety"; Rec."HISAllow Equipment OccSafety") { ApplicationArea = All; }
            field("HISEquipment Admin"; Rec."HISEquipment Admin") { ApplicationArea = All; }
            field("HISCompliance Officer"; Rec."HISCompliance Officer") { ApplicationArea = All; }
            field("HISCompany Location Code"; Rec."HISCompany Location Code") { ApplicationArea = All; }
            field("HISEdit Job Closing"; Rec."HISEdit Job Closing") { ApplicationArea = All; }
            field("HISEdit Job Sales Correction"; Rec."HISEdit Job Sales Correction") { ApplicationArea = All; }
            field("HISSet Job Status to Completed"; Rec."HISSet Job Status to Completed") { ApplicationArea = All; }
            field("HISUpdate Prices In Entries"; Rec."HISUpdate Prices In Entries")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAll Vendors visible"; Rec."HISAll Vendors visible") { ApplicationArea = All; }
            field(HISAllowPSPLineDelete; Rec.HISAllowPSPLineDelete) { ApplicationArea = All; }
            field(HISAllowResetHandymanStatus; Rec.HISAllowResetHandymanStatus) { ApplicationArea = All; }
            // Start HIS Ticket#200181178
            field(HISNoChangeCustLedEntryDueDate; Rec.HISNoChangeCustLedEntryDueDate) { ApplicationArea = All; }
            // Stop HIS Ticket#200181178
        }
    }
}
