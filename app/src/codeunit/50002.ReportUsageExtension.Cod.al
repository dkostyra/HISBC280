codeunit 50002 HISReportUsageExtension
{
    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnInitUsageFilterOnElseCase, '', false, false)]
    local procedure ExtendWithMyValuesOnInitUsageFilterOnElseCase(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    begin
        case ReportUsage of
            Enum::"Report Selection Usage"::HISSalesProFormaCreditMemo:
                ReportUsage2 := Enum::"Report Selection Usage Sales"::HISProFormaCreditMemo;
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnSetUsageFilterOnAfterSetFiltersByReportUsage, '', false, false)]
    local procedure ExtendWithMyValuesOnSetUsageFilterOnAfterSetFiltersByReportUsage(ReportUsage2: Option; var Rec: Record "Report Selections")
    var
        ReportSelectionUsageSales: Enum "Report Selection Usage Sales";
    begin
        ReportSelectionUsageSales := Enum::"Report Selection Usage Sales"::HISProFormaCreditMemo;
        case ReportUsage2 of
            ReportSelectionUsageSales.AsInteger():
                Rec.SetRange(Usage, Enum::"Report Selection Usage"::HISSalesProFormaCreditMemo);
        end;
    end;
}