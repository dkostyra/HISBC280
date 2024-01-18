report 50089 HISUpdateLanguageCodeVendCust
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/UpdateLanguageCodeVendCust.rdlc';

    dataset
    {
        dataitem(Company; Company)
        {

            trigger OnAfterGetRecord()
            begin
                if StrPos(Company.Name, 'Archiv') <> 0 then
                    CurrReport.Skip;

                if bUpdateVendors then
                    UpdateVendors(Company.Name);
                if bUpdateCustomers then
                    UpdateCustomers(Company.Name);
            end;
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

    var
        bUpdateVendors: Boolean;
        bUpdateCustomers: Boolean;

    local procedure UpdateVendors(CompName: Text[100])
    var
        Vendor: Record Vendor;
    begin
        Vendor.Reset;
        Vendor.ChangeCompany(CompName);
        Vendor.SetRange("Language Code", '');
        if Vendor.FindSet(true, false) then begin
            repeat
                Vendor."Language Code" := GetLanguageCode(Vendor."Gen. Bus. Posting Group");
                if Vendor."Country/Region Code" = '' then
                    if Vendor."Gen. Bus. Posting Group" = 'INLAND' then
                        Vendor."Country/Region Code" := 'DE';
                Vendor.Modify;
            until Vendor.Next = 0;
        end;
    end;

    local procedure UpdateCustomers(CompName: Text[100])
    var
        Customer: Record Customer;
    begin
        Customer.Reset;
        Customer.ChangeCompany(CompName);
        Customer.SetRange("Language Code", '');
        if Customer.FindSet(true, false) then begin
            repeat
                Customer."Language Code" := GetLanguageCode(Customer."Gen. Bus. Posting Group");
                if Customer."Country/Region Code" = '' then
                    if Customer."Gen. Bus. Posting Group" = 'INLAND' then
                        Customer."Country/Region Code" := 'DE';
                Customer.Modify;
            until Customer.Next = 0;
        end;
    end;

    local procedure GetLanguageCode(GenBusPosGrp: Code[20]) LangCode: Code[20]
    begin

        case GenBusPosGrp of
            'DRITTLAND', 'EU':
                LangCode := 'ENU';
            'INLAND', 'VERB DRITT', 'VERB EU', 'VERB INL', 'VERB NAT':
                LangCode := 'DEU';
        end;
        if StrPos(GenBusPosGrp, 'AT') <> 0 then
            LangCode := 'DEU';
        if StrPos(GenBusPosGrp, 'DRITT') <> 0 then
            LangCode := 'ENU';
    end;
}

