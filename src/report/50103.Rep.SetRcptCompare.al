report 50103 HISSetRcptCompare
{
    ApplicationArea = All;
    Caption = 'HISSetRcptCompare';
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
                if PurchSetup.Get() then begin
                    PurchSetup.HISGetRcptLinesOrderCompare := true;
                    PurchSetup.Modify();
                end;
            end;
        }
    }

    labels
    {
    }
}
