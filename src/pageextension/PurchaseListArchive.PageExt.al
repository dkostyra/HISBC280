#pragma implicitwith disable
pageextension 50117 "HISPurchase List Archive" extends "Purchase List Archive"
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
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Location Code")
        {
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Currency Code")
        {
            field("HISCreated by"; Rec."HISCreated by")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISCreated on"; Rec."HISCreated on")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISChanged by"; Rec."HISChanged by")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISChanged on"; Rec."HISChanged on")
            {
                ApplicationArea = All;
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
