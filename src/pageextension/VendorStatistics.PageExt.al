#pragma implicitwith disable
pageextension 50064 "HISVendor Statistics" extends "Vendor Statistics"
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
    trigger OnOpenPage()
    begin
        SetVendorFilter();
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
            Rec.SetFilter("No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
