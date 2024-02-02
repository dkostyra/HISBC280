#pragma implicitwith disable
pageextension 50082 HISpageextension50082 extends "Purch. Credit Memo Statistics"
{
    // 004 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"


    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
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
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get;
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore

