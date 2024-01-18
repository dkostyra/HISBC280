report 50116 "HISLieferanten LkSG"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/LieferantenLkSG.rdlc';

    dataset
    {
        dataitem(Company; Company)
        {
            column(Comp_Name; Company.Name)
            {
            }
            dataitem(Vendor; Vendor)
            {
                column(Vend_No; Vendor."No.")
                {
                }
                column(Vend_Name; Vendor.Name)
                {
                }
                column(Vend_NetChange; Vendor."Net Change (LCY)")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Vendor.CalcFields("Purchases (LCY)");
                    if Vendor."Purchases (LCY)" < 5000 then
                        CurrReport.Skip;
                end;

                trigger OnPreDataItem()
                begin
                    Vendor.ChangeCompany(Company.Name);
                    PurchSetup.ChangeCompany(Company.Name);
                    PurchSetup.Get;
                    if PurchSetup."Vendor Filter" <> '' then
                        Vendor.SetFilter("No.", PurchSetup."Vendor Filter");
                    Vendor.SetFilter("Date Filter", '01.01.2022..31.12.2022');
                    //FORMAT(CALCDATE('<-24M>',WORKDATE)));
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if StrPos(UpperCase(Company.Name), 'ARCHIV') <> 0 then
                    CurrReport.Skip;
                if StrPos(UpperCase(Company.Name), '_ALT') <> 0 then
                    CurrReport.Skip;
                if StrPos(UpperCase(Company.Name), 'TEST') <> 0 then
                    CurrReport.Skip;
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
        PurchSetup: Record "Purchases & Payables Setup";
        MyDateFilter: Text[30];
}

