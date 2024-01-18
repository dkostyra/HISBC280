report 50113 "HISCompare Contact Vendor Mail"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/CompareContactVendorMail.rdlc';

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            PrintOnlyIfDetail = false;
            column(VendNo; Vendor."No.")
            {
            }
            column(VendMail; Vendor."E-Mail")
            {
            }
            column(ContNo; ContNo)
            {
            }
            column(ContMail; ContMail)
            {
            }

            trigger OnAfterGetRecord()
            begin
                ContMail := '';
                ContNo := '';
                ContBusRel.SetRange("Link to Table", ContBusRel."Link to Table"::Vendor);
                ContBusRel.SetRange("No.", Vendor."No.");
                if ContBusRel.FindSet then
                    repeat
                        Cont.Get(ContBusRel."Contact No.");
                        if Cont.Type = Cont.Type::Company then begin
                            ContNo := Cont."No.";
                            ContMail := Cont."E-Mail";
                        end;
                    until ContBusRel.Next = 0;

                Cont.Get(ContNo);
                if Cont."E-Mail" <> Vendor."E-Mail" then begin
                    if (Cont."E-Mail" = '') and (Vendor."E-Mail" <> '') then begin
                        if Confirm('Kontakt E-Mail %1 mit Kreditor E-Mail %2 aktualisieren?', false, Cont."E-Mail", Vendor."E-Mail") then begin
                            Cont."E-Mail" := Vendor."E-Mail";
                            Cont.Modify;
                        end;
                    end;
                    if (Cont."E-Mail" <> '') and (Vendor."E-Mail" = '') then begin
                        if Confirm('Kreditor E-Mail %1 mit Kontakt E-Mail %2 aktualisieren?', false, Vendor."E-Mail", Cont."E-Mail") then begin
                            Vendor."E-Mail" := Cont."E-Mail";
                            Vendor.Modify;
                        end;
                    end;
                    if (Cont."E-Mail" <> '') and (Vendor."E-Mail" <> '') then begin
                        Message('Die Mailadresse Kreditor %1 zum Unternehmenskontakt ist unterschiedlich: %1 - %2', Vendor."E-Mail", Cont."E-Mail");
                    end;
                end else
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
        ContNo: Code[20];
        ContMail: Text[250];
        ContBusRel: Record "Contact Business Relation";
        Cont: Record Contact;
}

