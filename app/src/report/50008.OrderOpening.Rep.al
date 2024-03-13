report 50008 "HISOrder Opening"
{
    ApplicationArea = All;
    Caption = 'Order Opening';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     171          Created
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/OrderOpening.rdlc';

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
            column(EndingDate_Job; "Ending Date")
            {
            }
            column(IndividualField1Caption_Job; "HISIndividual Field Caption 1")
            {
            }
            column(IndividualField1Value_Job; "HISIndividual Field Value 1")
            {
            }
            column(IndividualField2Caption_Job; "HISIndividual Field Caption 2")
            {
            }
            column(IndividualField2Value_Job; "HISIndividual Field Value 2")
            {
            }
            column(IndividualField3Caption_Job; "HISIndividual Field Caption 3")
            {
            }
            column(IndividualField3Value_Job; "HISIndividual Field Value 3")
            {
            }
            column(IndividualField4Caption_Job; "HISIndividual Field Caption 4")
            {
            }
            column(IndividualField4Value_Job; "HISIndividual Field Value 4")
            {
            }
            column(IndividualField5Caption_Job; "HISIndividual Field Caption 5")
            {
            }
            column(IndividualField5Value_Job; "HISIndividual Field Value 5")
            {
            }
            column(IndividualField6Caption_Job; "HISIndividual Field Caption 6")
            {
            }
            column(IndividualField6Value_Job; "HISIndividual Field Value 6")
            {
            }
            column(No_Job; "No.")
            {
            }
            column(PaymentTermsCode_Job; "Payment Terms Code")
            {
            }
            column(PlaceOfPerformance; PlaceOfPerformance)
            {
            }
            column(Responsible2Name_Job; "KVSPSAResponsible Name")
            {
            }
            column(ResponsibleName_Job; "KVSPSAResponsible Name")
            {
            }
            column(SellToAddr1; SellToAddr[1])
            {
            }
            column(SellToAddr2; SellToAddr[2])
            {
            }
            column(SellToAddr3; SellToAddr[3])
            {
            }
            column(SellToAddr4; SellToAddr[4])
            {
            }
            column(SellToContact_Job; "Sell-to Contact")
            {
            }
            column(StartingDate_Job; "Starting Date")
            {
            }
            dataitem("PSA Job PSP Line"; KVSPSAJobPSPLine)
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting(Active, "Job No.", Type, "No.", "Phase Code", "Task Code", "Step Code", PSPStatus) where(Active = const(true), Type = const("Work Package"));
                column(BudgetTotalCostWOh_PSPLine; "HISBudgetTotalCost w Oh (LCY)") { }
                column(JobNo_PSPSLine; "Job No.") { }
                column(No_PSPLine; "No.") { }
                column(TotalCostLCY_PSPLine; "Total Cost (LCY)") { }
                column(TotalPriceLCY_PSPLine; "Total Price (LCY)") { }
                column(Type_PSPLine; Type) { }
                column(Version_PSPSLine; "Version No.") { }
                column(WorkPackageDescription_PSPLine; WorkPackage.Description) { }

                trigger OnAfterGetRecord()
                begin
                    if not WorkPackage.Get("No.") then
                        WorkPackage.Init();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                SellToAddr[1] := Job."Sell-to Customer Name";
                if Job."Sell-to Customer Name 2" <> '' then
                    SellToAddr[1] := StrSubstNo('%1, %2', SellToAddr[1], Job."Sell-to Customer Name 2");
                // if "Sell-to Name 3" <> '' then begin
                //     SellToAddr[1] := StrSubstNo('%1, %2', SellToAddr[1], "Sell-to Name 3");
                // end;

                SellToAddr[2] := "Sell-to Address";
                if "Sell-to Address 2" <> '' then
                    SellToAddr[2] := StrSubstNo('%1, %2', SellToAddr[2], "Sell-to Address 2");

                SellToAddr[3] := StrSubstNo('%1 %2', "Sell-to Post Code", "Sell-to City");

                SellToAddr[4] := "Sell-to Country/Region Code";

                PlaceOfPerformance := "Ship-to Name";
                if "Ship-to Address" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address");
                if "Ship-to Address 2" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address 2");
                if "Ship-to City" <> '' then
                    PlaceOfPerformance := StrSubstNo('%1, %2 %3', PlaceOfPerformance, "Ship-to Post Code", "Ship-to City");
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));
            column(Picture_CompanyInfo; CompanyInfo.Picture)
            {
            }
        }
    }

    labels
    {
        ReportCaptionLbl = 'Order opening';
        PageCaptionLbl = 'Page %1 of %2';
        JobNoCaptionLbl = 'Order No.';
        FollowUpOrderCaptionLbl = 'Follow up Order of';
        ResponsibleCaptionLbl = 'Person Responsible';
        Responsible2CaptionLbl = 'Site Manager';
        StartingDateCaptionLbl = 'Starting Date:';
        EndingDateCaptionLbl = 'Planned Ending Date:';
        PlaceOfPerformanceCaptionLbl = 'Place of Performance';
        DescriptionCaptionLbl = 'Short Text:';
        PaymentTermsCaptionLbl = 'Payment Terms:';
        ContactPersonCaptionLbl = 'Contact Person:';
        OrderOpenTextCaptionLbl = 'An order is to be opened as follows:';
        CustomerAddrCaptionLbl = 'Customer Address:';
        ResultValueCaptionLbl = 'Result';
        ResultPercCaptionLbl = 'Result %';
        SumCostsCaptionLbl = 'Sum Costs';
        SalesOrderValue = 'Sales (Order value)';
        BudgetTotalCostWOHCaptionLbl = 'Budget Total Cost w. Oh.';
    }

    trigger OnPreReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        WorkPackage: Record "KVSPSAWork Package";
        PlaceOfPerformance: Text[250];
        SellToAddr: array[4] of Text[250];
}
