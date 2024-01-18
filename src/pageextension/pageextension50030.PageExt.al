pageextension 50030 HISpageextension50030 extends "Purchase List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS181  2020-01-19  DAKO    200044295    aWF Fields inserted.
    // 002 HIS207  2021-02-12  DAKO    200045674    New Field "Posting Description"
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 004 HIS     2023-12-07  DAKO                 New Field "Calc. Order No."
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Currency Code")
        {
            field("HISCalc. Order No."; "Calc. Order No.")
            {
            }
            field("HISaWF - Project No."; "aWF - Project No.")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Status Code"; "aWF Status Code")
            {
                Description = 'HIS New';
            }
            field("HISaWF Status Name"; "aWF Status Name")
            {
                Description = 'HIS New';
            }
            field("HISaWF Work Package Code"; "aWF Work Package Code")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Part Project Leader"; "aWF Part Project Leader")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Amount"; "aWF Amount")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CopyBuyFromVendorFilter;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CopyBuyFromVendorFilter;
    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    local procedure _HISFct_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rUserSetup: Record "User Setup";
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."All Vendors visible" then
            exit;
        rPurchSetup.Get;
        if rPurchSetup."Vendor Filter" <> '' then begin
            FilterGroup(2);
            SetFilter("Buy-from Vendor No.", rPurchSetup."Vendor Filter");
            FilterGroup(0);
        end;
    end;
}

