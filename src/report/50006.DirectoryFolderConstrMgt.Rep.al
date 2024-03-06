report 50006 "Directory Folder Constr. Mgt."
{
    ApplicationArea = All;
    Caption = 'Directory Folder Construction management';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     172          Created
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/DirectoryFolderConstrMgt.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.";
            column(Description2_Job; "Description 2")
            {
            }
            column(Description_Job; Description)
            {
            }
            column(InividualFieldVal; "HISIndividual Field Value 6")
            {
            }
            column(No_Job; "No.")
            {
            }
            column(ResponsibleName_Job; "KVSPSAResponsible Name")
            {
            }
            column(SellToContact_Job; "Sell-to Contact")
            {
            }
            column(ShipToContact_Job; "Ship-to Contact")
            {
            }
            dataitem(StaticDocData; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(AssemblyInstrSheetCaption; C_AssemblyInstrSheetLbl) { }
                column(AttachmentsCaption; C_AttachmentsLbl) { }
                column(ContactPersonCustCaption; C_ContactPersonCustLbl) { }
                column(DescriptionCaption; C_DescriptionLbl) { }
                column(GenCorrespondenceCaption; C_GeneralCorrespondenceLbl) { }
                column(InvCopyCaption; C_InvCopyLbl) { }
                column(MaterialForScopeOfPerfCaption; C_MaterialForScopeOfPerformanceLbl) { }
                column(MaterialWithoutCalcCaption; C_MaterialWithouCalculationLbl) { }
                column(OrderCaption; C_OrderLbl) { }
                column(OrderNoCaption; C_OrderNoLbl) { }
                column(OrderOpeningCaption; C_OrderOpeningLbl) { }
                column(PageCaption; C_PageLbl) { }
                column(Picture_CompInfo; CompanyInformation.Picture) { }
                column(ProdReportCaption; C_ProductionReportLbl) { }
                column(ProjectManagerCaption; C_ProjectManagerLbl) { }
                column(QuoteNoCaption; C_QuoteNoLbl) { }
                column(ReportCaption; C_ReportCaptionLbl) { }
                column(RequestCalcOfferCaption; C_RequestCalculationOfferLbl) { }
                column(ScopeOfPerfCaption; C_ScopeOfPerformanceLbl) { }
                column(TimesheetsCaption; C_TimesheetsLbl) { }
            }
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get();
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        C_AssemblyInstrSheetLbl: Label 'Assembly instruction sheet';
        C_AttachmentsLbl: Label 'Attachments';
        C_ContactPersonCustLbl: Label '1. Contact person customer:';
        C_DescriptionLbl: Label 'Description:';
        C_GeneralCorrespondenceLbl: Label 'General correspondence';
        C_InvCopyLbl: Label 'Invoice Copy';
        C_MaterialForScopeOfPerformanceLbl: Label 'Material for Scope of Performance';
        C_MaterialWithouCalculationLbl: Label 'Material without calculation';
        C_OrderLbl: Label 'Order';
        C_OrderNoLbl: Label 'Order No.:';
        C_OrderOpeningLbl: Label 'Order opening';
        C_PageLbl: Label 'Page %1 of %2';
        C_ProductionReportLbl: Label 'Production Report';
        C_ProjectManagerLbl: Label 'Project Manager:';
        C_QuoteNoLbl: Label 'Order No.:';
        C_ReportCaptionLbl: Label 'Directory Folder Construction Management';
        C_RequestCalculationOfferLbl: Label 'Request / Calculation / Offer';
        C_ScopeOfPerformanceLbl: Label 'Scope of performance';
        C_TimesheetsLbl: Label 'Timesheets';
}
