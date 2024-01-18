pageextension 50061 HISpageextension50061 extends "Posted Purchase Receipts"
{
    // #1..14
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS001  2019-11-04  DAKO    100045912    New Field "Vendor Shipment No."
    // 002 HIS089  2020-06-15  DAKO    100056100    New Field "Posting Description"
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
            }
        }
        addafter("Shipment Method Code")
        {
            field("HISVendor Shipment No."; "Vendor Shipment No.")
            {
                Description = 'HIS New';
            }
        }
    }


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    HasFilters := GetFilters <> '';
    SetSecurityFilterOnRespCenter;
    if HasFilters and not Find then
      if FindFirst then;
    IsOfficeAddin := OfficeMgt.IsAvailable;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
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

