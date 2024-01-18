report 50097 "HISRelease Vendor Customer"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                oBlockedUser := Vendor."Blocked (User)";
                Vendor."Blocked (User)" := Vendor.Blocked;
                MandFieldsLibLoc.FinishVend(Vendor);
                Vendor."Blocked (User)" := oBlockedUser;
                Vendor."Blocked By" := Vendor."Blocked By"::" ";
                Vendor.Blocked := Vendor.Blocked::" ";
                Vendor.Modify;
            end;

            trigger OnPreDataItem()
            begin
                if not bVend then
                    CurrReport.Break;
                if Vendor.GetFilters = '' then
                    if not Confirm('Sie haben keinen Filter für Kreditoren eingetragen. Sollen alle Kreditoren abgeschlossen werden?', false) then
                        CurrReport.Break;
            end;
        }
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                oBlockedUser := Customer."Blocked (User)";
                Customer."Blocked (User)" := Customer.Blocked;
                MandFieldsLibLoc.FinishCust(Customer);
                Customer."Blocked (User)" := oBlockedUser;
                Customer."Blocked By" := Customer."Blocked By"::" ";
                Customer.Blocked := Customer.Blocked::" ";
                Customer.Modify;
            end;

            trigger OnPreDataItem()
            begin
                if not bCust then
                    CurrReport.Break;
                if Customer.GetFilters = '' then
                    if not Confirm('Sie haben keinen Filter für Debitoren eingetragen. Sollen alle Debitoren abgeschlossen werden?', false) then
                        CurrReport.Break;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Kreditoren freigeben"; bVend)
                {
                }
                field("Debitoren Freigeben"; bCust)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        MandFieldsLibLoc: Codeunit "Mandatory Fields Lib";
        bCust: Boolean;
        bVend: Boolean;
        oBlockedUser: Integer;
}

