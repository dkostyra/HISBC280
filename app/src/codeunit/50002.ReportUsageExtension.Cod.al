// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-05  AnMa    200169576   Correction ReportUsage
codeunit 50002 HISReportUsageExtension
{
    /*
    // Start HIS Ticket#200169576
    // KUMAVISION Erweiterung verwenden
    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnInitUsageFilterOnElseCase, '', false, false)]
    local procedure ExtendWithMyValuesOnInitUsageFilterOnElseCase(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    begin
        case ReportUsage of
            Enum::"Report Selection Usage"::HISSalesProFormaCreditMemo:
                ReportUsage2 := Enum::"Report Selection Usage Sales"::HISProFormaCreditMemo;
        end;
    end;
    */
    // Stop HIS Ticket#200169576

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnSetUsageFilterOnAfterSetFiltersByReportUsage, '', false, false)]
    local procedure ExtendWithMyValuesOnSetUsageFilterOnAfterSetFiltersByReportUsage(ReportUsage2: Option; var Rec: Record "Report Selections")
    var
        ReportSelectionUsageSales: Enum "Report Selection Usage Sales";
    begin
        // Start HIS Ticket#200169576
        //ReportSelectionUsageSales := Enum::"Report Selection Usage Sales"::HISSalesProFormaCreditMemo;
        ReportSelectionUsageSales := Enum::"Report Selection Usage Sales"::KVSKBASalesProFormaCrMemo;
        // Stop HIS Ticket#200169576
        case ReportUsage2 of
            ReportSelectionUsageSales.AsInteger():
                // Start HIS Ticket#200169576
                //Rec.SetRange(Usage, Enum::"Report Selection Usage"::HISSalesProFormaCreditMemo);
                Rec.SetRange(Usage, Enum::"Report Selection Usage"::KVSKBASalesProFormaCrMemo);
        // Stop HIS Ticket#200169576
        end;
    end;
}