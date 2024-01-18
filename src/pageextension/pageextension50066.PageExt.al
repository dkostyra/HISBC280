pageextension 50066 HISpageextension50066 extends "Purchase Statistics"
{
    // 004 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    PurchSetup.Get;
    AllowInvDisc :=
      not (PurchSetup."Calc. Inv. Discount" and VendInvDiscRecExists("Invoice Disc. Code"));
    #4..6
    OnOpenPageOnBeforeSetEditable(AllowInvDisc,AllowVATDifference);
    CurrPage.Editable := AllowVATDifference or AllowInvDisc;
    SetVATSpecification;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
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

