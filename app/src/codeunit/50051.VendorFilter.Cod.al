codeunit 50051 HISVendorFilter
{
    internal procedure SetVendorFilter(var Vendor: Record Vendor)
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Vendor.FilterGroup := 50000;
            Vendor.SetFilter("No.", rPurchSetup."HISVendor Filter");
            Vendor.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var Contact: Record Contact)
    var
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Contact.FilterGroup := 50000;
            Contact.SetRange("KVSKBA Internal", false);
            Contact.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchaseHeaderArchive: Record "Purchase Header Archive")
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchaseHeaderArchive.FilterGroup := 50000;
            PurchaseHeaderArchive.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchaseHeaderArchive.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.")
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchCrMemoHeader.FilterGroup := 50000;
            PurchCrMemoHeader.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchCrMemoHeader.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchInvHeader: Record "Purch. Inv. Header")
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchInvHeader.FilterGroup := 50000;
            PurchInvHeader.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchInvHeader.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchRcptHeader: Record "Purch. Rcpt. Header")
    var
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchRcptHeader.FilterGroup := 50000;
            PurchRcptHeader.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchRcptHeader.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchaseHeader: Record "Purchase Header")
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchaseHeader.FilterGroup := 50000;
            PurchaseHeader.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchaseHeader.FilterGroup := 0;
        end;
    end;

    internal procedure SetVendorFilter(var PurchaseLine: Record "Purchase Line")
    var
        rPurchSetup: Record "Purchases & Payables Setup";

    begin
        if UserSeesAll() then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            PurchaseLine.FilterGroup := 50000;
            PurchaseLine.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            PurchaseLine.FilterGroup := 0;
        end;
    end;

    local procedure UserSeesAll(): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        exit(UserSetup."HISAll Vendors visible");
    end;
}
