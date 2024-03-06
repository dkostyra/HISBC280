#pragma implicitwith disable
pageextension 50066 "HISPurchase Statistics" extends "Purchase Statistics"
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

    trigger OnOpenPage()
    begin
        // HIS.DAKO++
        SetVendorFilter();
        // HIS.DAKO--
    end;

    local procedure SetVendorFilter()
    var
        rPurchSetup: Record "Purchases & Payables Setup";
        rUserSetup: Record "User Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
