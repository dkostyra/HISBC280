report 50116 "HISLieferanten LkSG"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = Excel;
    ExcelLayout = './src/layout/50116.LieferantenLkSG.xlsx';

    dataset
    {
        dataitem(Company; Company)
        {
            RequestFilterFields = Name;

            column(CompanyName; Name)
            {
            }

            dataitem(Vendor; Vendor)
            {
                column(VendorNo; "No.")
                {
                }

                column(VendorName; Name)
                {
                }

                column(PurchasesLCY; "Purchases (LCY)")
                {
                }

                trigger OnPreDataItem()
                begin
                    if DateFilter = '' then
                        Error('Bitte geben Sie einen Datumsfilter ein.');

                    ChangeCompany(Company.Name);
                    SetFilter("Date Filter", DateFilter);
                end;

                trigger OnAfterGetRecord()
                begin
                    CalcFields("Purchases (LCY)");
                    if "Purchases (LCY)" = 0 then
                        CurrReport.Skip();
                end;
            }
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Filter)
                {
                    field(DateFilterField; DateFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Datumsfilter';
                        ToolTip = 'Geben Sie den Datumsfilter für die Umsätze ein (z.B. 01.01.2023..31.12.2023)';
                    }
                }
            }
        }
    }

    var
        DateFilter: Text;
}
