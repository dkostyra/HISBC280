pageextension 50117 HISpageextension50117 extends "Purchase List Archive"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS080  2020-05-11  DAKO    100054386    New Field "Purchase Order Type", Posting Description
    // 002 KT1530  2021-06-17  DAKO    KT1539       New Fields "Created by", "Created on", "Changed by", "Changed on"
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("Interaction Exist")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Location Code")
        {
            field("HISPurchase Order Type"; "Purchase Order Type")
            {
                Description = 'HIS New';
            }
        }
        addafter("Currency Code")
        {
            field("HISCreated by"; "Created by")
            {
                Description = 'HIS New';
            }
            field("HISCreated on"; "Created on")
            {
                Description = 'HIS New';
            }
            field("HISChanged by"; "Changed by")
            {
                Description = 'HIS New';
            }
            field("HISChanged on"; "Changed on")
            {
                Description = 'HIS New';
            }
        }
    }


    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
    // hIS.DAKO++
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

