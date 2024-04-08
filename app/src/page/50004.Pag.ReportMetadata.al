page 50004 HISReportMetadata
{
    ApplicationArea = All;
    Caption = 'ReportMetadata';
    AdditionalSearchTerms = 'Development';
    Editable = false;
    PageType = List;
    SourceTable = "Report Metadata";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(RepeaterCtrl)
            {
                field(ID; Rec.ID) { }
                field(Name; Rec.Name) { }
                field(Caption; Rec.Caption) { }
                field("UseRequestPage"; Rec.UseRequestPage) { }
                field(UseSystemPrinter; Rec.UseSystemPrinter) { }
                field(EnableExternalImages; Rec.EnableExternalImages) { }
                field(EnableHyperLinks; Rec.EnableHyperLinks) { }
                field(EnableExternalAssemblies; Rec.EnableExternalAssemblies) { }
                field(ProcessingOnly; Rec.ProcessingOnly) { }
                field(ShowPrintStatus; Rec.ShowPrintStatus) { }
                field(TransactionType; Rec."TransactionType") { }
                field(PaperSourceFirstPage; Rec.PaperSourceFirstPage) { }
                field(PaperSourceDefaultPage; Rec.PaperSourceDefaultPage) { }
                field(PaperSourceLastPage; Rec.PaperSourceLastPage) { }
                field(PreviewMode; Rec.PreviewMode) { }
                field(DefaultLayout; Rec."DefaultLayout") { }
                field(WordMergeDataItem; Rec.WordMergeDataItem) { }
                field(FirstDataItemTableID; Rec.FirstDataItemTableID) { }
                field(MaxRows; Rec.MaxRows) { }
                field(MaxDocuments; Rec.MaxDocuments) { }
                field(Timeout; Rec.Timeout) { }
                field(AllowScheduling; Rec.AllowScheduling) { }
                field(DefaultLayoutName; Rec.DefaultLayoutName) { }
                field(FormatRegion; Rec.FormatRegion) { }
                field(ExcelLayoutMultipleDataSheets; Rec.ExcelLayoutMultipleDataSheets) { }
                field(SystemCreatedAt; Rec.SystemCreatedAt) { }
                field(SystemCreatedBy; Rec.SystemCreatedBy) { }
                field(SystemId; Rec.SystemId) { }
                field(SystemModifiedAt; Rec.SystemModifiedAt) { }
                field(SystemModifiedBy; Rec.SystemModifiedBy) { }
            }
        }
    }
}
