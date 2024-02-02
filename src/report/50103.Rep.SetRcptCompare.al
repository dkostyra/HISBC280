report 50103 HISSetRcptCompare
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/SetRcptCompare.rdlc';

    dataset
    {
        dataitem(Company; Company)
        {

            trigger OnAfterGetRecord()
            var
                PurchSetup: Record "Purchases & Payables Setup";
            begin
                PurchSetup.ChangeCompany(Company.Name);
                if PurchSetup.Get then begin
                    PurchSetup."HISGet Rcpt. Lines Order Compare" := true;
                    PurchSetup.Modify;
                end;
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
}

