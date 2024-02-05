#pragma implicitwith disable
pageextension 50116 HISpageextension50116 extends "Purchase Quote Archive"
{
    // #1..44
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KT1530  2021-06-17  DAKO    KT1539       New Fields "Created by", "Created on", "Changed by", "Changed on"
    // 002 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("Interaction Exist")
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


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IsBuyFromCountyVisible := FormatAddress.UseCounty("Buy-from Country/Region Code");
    IsPayToCountyVisible := FormatAddress.UseCounty("Pay-to Country/Region Code");
    IsShipToCountyVisible := FormatAddress.UseCounty("Ship-to Country/Region Code");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // HIS.DAKO++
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

