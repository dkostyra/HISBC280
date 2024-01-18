report 50006 "Directory Folder Constr. Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     172          Created
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/DirectoryFolderConstrMgt.rdlc';

    Caption = 'Directory Folder Construction management';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.";
            column(No_Job; "No.")
            {
            }
            column(Description_Job; Description)
            {
            }
            column(Description2_Job; "Description 2")
            {
            }
            column(InividualFieldVal; "Individual Field Value 6")
            {
            }
            column(ResponsibleName_Job; "Responsible Name")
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
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(Picture_CompInfo; CompanyInformation.Picture)
                {
                }
                column(PageCaption; C_PageLbl)
                {
                }
                column(ReportCaption; C_ReportCaptionLbl)
                {
                }
                column(OrderCaption; C_OrderLbl)
                {
                }
                column(ProdReportCaption; C_ProductionReportLbl)
                {
                }
                column(InvCopyCaption; C_InvCopyLbl)
                {
                }
                column(TimesheetsCaption; C_TimesheetsLbl)
                {
                }
                column(AssemblyInstrSheetCaption; C_AssemblyInstrSheetLbl)
                {
                }
                column(OrderOpeningCaption; C_OrderOpeningLbl)
                {
                }
                column(RequestCalcOfferCaption; C_RequestCalculationOfferLbl)
                {
                }
                column(ScopeOfPerfCaption; C_ScopeOfPerformanceLbl)
                {
                }
                column(AttachmentsCaption; C_AttachmentsLbl)
                {
                }
                column(MaterialForScopeOfPerfCaption; C_MaterialForScopeOfPerformanceLbl)
                {
                }
                column(GenCorrespondenceCaption; C_GeneralCorrespondenceLbl)
                {
                }
                column(MaterialWithoutCalcCaption; C_MaterialWithouCalculationLbl)
                {
                }
                column(QuoteNoCaption; C_QuoteNoLbl)
                {
                }
                column(DescriptionCaption; C_DescriptionLbl)
                {
                }
                column(OrderNoCaption; C_OrderNoLbl)
                {
                }
                column(ProjectManagerCaption; C_ProjectManagerLbl)
                {
                }
                column(ContactPersonCustCaption; C_ContactPersonCustLbl)
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get;
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        C_PageLbl: Label 'Page %1 of %2';
        C_ReportCaptionLbl: Label 'Directory Folder Construction Management';
        C_OrderLbl: Label 'Order';
        C_ProductionReportLbl: Label 'Production Report';
        C_InvCopyLbl: Label 'Invoice Copy';
        C_TimesheetsLbl: Label 'Timesheets';
        C_AssemblyInstrSheetLbl: Label 'Assembly instruction sheet';
        C_OrderOpeningLbl: Label 'Order opening';
        C_RequestCalculationOfferLbl: Label 'Request / Calculation / Offer';
        C_ScopeOfPerformanceLbl: Label 'Scope of performance';
        C_AttachmentsLbl: Label 'Attachments';
        C_MaterialForScopeOfPerformanceLbl: Label 'Material for Scope of Performance';
        C_GeneralCorrespondenceLbl: Label 'General correspondence';
        C_MaterialWithouCalculationLbl: Label 'Material without calculation';
        C_QuoteNoLbl: Label 'Order No.:';
        C_DescriptionLbl: Label 'Description:';
        C_OrderNoLbl: Label 'Order No.:';
        C_ProjectManagerLbl: Label 'Project Manager:';
        C_ContactPersonCustLbl: Label '1. Contact person customer:';
}

