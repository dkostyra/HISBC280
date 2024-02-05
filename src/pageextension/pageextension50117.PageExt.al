#pragma implicitwith disable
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
            field("HISPosting Description"; Rec."Posting Description")
            {
                Description = 'HIS New';
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Location Code")
        {
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
        addafter("Currency Code")
        {
            field("HISCreated by"; Rec."HISCreated by")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISCreated on"; Rec."HISCreated on")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISChanged by"; Rec."HISChanged by")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISChanged on"; Rec."HISChanged on")
            {
                Description = 'HIS New';
                ApplicationArea = All;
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

