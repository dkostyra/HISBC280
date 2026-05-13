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

            dataitem(Integer; Integer)
            {
                column(CompanyName; CompanyName)
                {
                }

                column(No; No)
                {
                }

                column(PartnerName; PartnerName)
                {
                }

                column(CountryCode; CountryCode)
                {
                }

                column(AmountLCY; AmountLCY)
                {
                }

                trigger OnPreDataItem()
                begin
                    if ShowCustomers then
                        SetRange(Number, 1, TempCustomer.Count)
                    else
                        SetRange(Number, 1, TempVendor.Count);
                end;

                trigger OnAfterGetRecord()
                begin
                    if ShowCustomers then begin
                        if TempCustomer.Get(TempCustomerNos.Get(Number)) then begin
                            CompanyName := Company.Name;
                            No := TempCustomer."No.";
                            PartnerName := TempCustomer.Name;
                            CountryCode := TempCustomer."Country/Region Code";
                            AmountLCY := TempCustomer."Budgeted Amount";
                        end;
                    end else
                        if TempVendor.Get(TempVendorNos.Get(Number)) then begin
                            CompanyName := Company.Name;
                            No := TempVendor."No.";
                            PartnerName := TempVendor.Name;
                            CountryCode := TempVendor."Country/Region Code";
                            AmountLCY := TempVendor."Budgeted Amount";
                        end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                TempVendor.Reset();
                TempVendor.DeleteAll();
                TempCustomer.Reset();
                TempCustomer.DeleteAll();
                Clear(TempVendorNos);
                Clear(TempCustomerNos);

                if ShowCustomers then
                    LoadCustomers()
                else
                    LoadVendors();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(ShowCustomersField; ShowCustomers)
                    {
                        ApplicationArea = All;
                        Caption = 'Debitoren anzeigen';
                        ToolTip = 'Aktivieren Sie diese Option, um Debitoren statt Kreditoren anzuzeigen';
                    }
                }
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

    local procedure LoadVendors()
    var
        Vendor: Record Vendor;
        PurchSetup: Record "Purchases & Payables Setup";
        LineNo: Integer;
    begin
        if DateFilter = '' then
            Error('Bitte geben Sie einen Datumsfilter ein.');

        Vendor.ChangeCompany(Company.Name);
        Vendor.SetFilter("Date Filter", DateFilter);

        PurchSetup.ChangeCompany(Company.Name);
        if PurchSetup.Get() then
            if PurchSetup."HISVendor Filter" <> '' then
                Vendor.SetFilter("No.", PurchSetup."HISVendor Filter");

        if Vendor.FindSet() then begin
            LineNo := 0;
            repeat
                Vendor.CalcFields("Purchases (LCY)");
                if Vendor."Purchases (LCY)" <> 0 then begin
                    LineNo += 1;
                    TempVendor := Vendor;
                    TempVendor."Budgeted Amount" := Vendor."Purchases (LCY)";
                    TempVendor.Insert();
                    TempVendorNos.Add(LineNo, Vendor."No.");
                end;
            until Vendor.Next() = 0;
        end;
    end;

    local procedure LoadCustomers()
    var
        Customer: Record Customer;
        LineNo: Integer;
    begin
        if DateFilter = '' then
            Error('Bitte geben Sie einen Datumsfilter ein.');

        Customer.ChangeCompany(Company.Name);
        Customer.SetFilter("Date Filter", DateFilter);

        if Customer.FindSet() then begin
            LineNo := 0;
            repeat
                Customer.CalcFields("Sales (LCY)");
                if Customer."Sales (LCY)" <> 0 then begin
                    LineNo += 1;
                    TempCustomer := Customer;
                    TempCustomer."Budgeted Amount" := Customer."Sales (LCY)";
                    TempCustomer.Insert();
                    TempCustomerNos.Add(LineNo, Customer."No.");
                end;
            until Customer.Next() = 0;
        end;
    end;

    var
        TempVendor: Record Vendor temporary;
        TempCustomer: Record Customer temporary;
        TempVendorNos: Dictionary of [Integer, Code[20]];
        TempCustomerNos: Dictionary of [Integer, Code[20]];
        DateFilter: Text;
        ShowCustomers: Boolean;
        CompanyName: Text[100];
        No: Code[20];
        PartnerName: Text[100];
        CountryCode: Code[10];
        AmountLCY: Decimal;
}
