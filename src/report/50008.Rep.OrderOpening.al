report 50008 "HISOrder Opening"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     171          Created
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/OrderOpening.rdlc';

    Caption = 'Order Opening';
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
            column(StartingDate_Job; "Starting Date")
            {
            }
            column(EndingDate_Job; "Ending Date")
            {
            }
            column(ResponsibleName_Job; "Responsible Name")
            {
            }
            column(Responsible2Name_Job; "Responsible Name")
            {
            }
            column(PaymentTermsCode_Job; "Payment Terms Code")
            {
            }
            column(IndividualField1Caption_Job; "Individual Field Caption 1")
            {
            }
            column(IndividualField1Value_Job; "Individual Field Value 1")
            {
            }
            column(IndividualField2Caption_Job; "Individual Field Caption 2")
            {
            }
            column(IndividualField2Value_Job; "Individual Field Value 2")
            {
            }
            column(IndividualField3Caption_Job; "Individual Field Caption 3")
            {
            }
            column(IndividualField3Value_Job; "Individual Field Value 3")
            {
            }
            column(IndividualField4Caption_Job; "Individual Field Caption 4")
            {
            }
            column(IndividualField4Value_Job; "Individual Field Value 4")
            {
            }
            column(IndividualField5Caption_Job; "Individual Field Caption 5")
            {
            }
            column(IndividualField5Value_Job; "Individual Field Value 5")
            {
            }
            column(IndividualField6Caption_Job; "Individual Field Caption 6")
            {
            }
            column(IndividualField6Value_Job; "Individual Field Value 6")
            {
            }
            column(SellToContact_Job; "Sell-to Contact")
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
            column(PlaceOfPerformance; PlaceOfPerformance)
            {
            }
            dataitem("PSA Job PSP Line"; "PSA Job PSP Line")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING(Active, "Job No.", Type, "No.", "Phase Code", "Task Code", "Step Code", Status) WHERE(Active = CONST(true), Type = CONST("Work Package"));
                column(JobNo_PSPSLine; "Job No.")
                {
                }
                column(Version_PSPSLine; "Version No.")
                {
                }
                column(Type_PSPLine; Type)
                {
                }
                column(No_PSPLine; "No.")
                {
                }
                column(TotalCostLCY_PSPLine; "Total Cost (LCY)")
                {
                }
                column(TotalPriceLCY_PSPLine; "Total Price (LCY)")
                {
                }
                column(BudgetTotalCostWOh_PSPLine; "Budget Total Cost w. Oh. (LCY)")
                {
                }
                column(WorkPackageDescription_PSPLine; WorkPackage.Description)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if not WorkPackage.Get("No.") then
                        WorkPackage.Init;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                SellToAddr[1] := "Sell-to Name";
                if "Sell-to Name 2" <> '' then begin
                    SellToAddr[1] := StrSubstNo('%1, %2', SellToAddr[1], "Sell-to Name 2");
                end;
                if "Sell-to Name 3" <> '' then begin
                    SellToAddr[1] := StrSubstNo('%1, %2', SellToAddr[1], "Sell-to Name 3");
                end;

                SellToAddr[2] := "Sell-to Address";
                if "Sell-to Address 2" <> '' then begin
                    SellToAddr[2] := StrSubstNo('%1, %2', SellToAddr[2], "Sell-to Address 2");
                end;

                SellToAddr[3] := StrSubstNo('%1 %2', "Sell-to Post Code", "Sell-to City");

                SellToAddr[4] := "Sell-to Country/Region Code";

                PlaceOfPerformance := "Ship-to Name";
                if "Ship-to Address" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address");
                end;
                if "Ship-to Address 2" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2', PlaceOfPerformance, "Ship-to Address 2");
                end;
                if "Ship-to City" <> '' then begin
                    PlaceOfPerformance := StrSubstNo('%1, %2 %3', PlaceOfPerformance, "Ship-to Post Code", "Ship-to City");
                end;
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(Picture_CompanyInfo; CompanyInfo.Picture)
            {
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
        CompanyInfo.Get;
        CompanyInfo.CalcFields(Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        WorkPackage: Record "Work Package";
        FormatAddr: Codeunit "Format Address";
        SellToAddr: array[4] of Text[250];
        PlaceOfPerformance: Text[250];
}

