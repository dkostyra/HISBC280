#pragma implicitwith disable
pageextension 50030 HISpageextension50030 extends "Purchase List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS181  2020-01-19  DAKO    200044295    aWF Fields inserted.
    // 002 HIS207  2021-02-12  DAKO    200045674    New Field "Posting Description"
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 004 HIS     2023-12-07  DAKO                 New Field "Calc. Order No."
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Currency Code")
        {
            field("HISCalc. Order No."; Rec."HISCalc. Order No.")
            {
                ApplicationArea = All;
            }
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Status Code"; Rec."HISaWF Status Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISaWF Status Name"; Rec."HISaWF Status Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF Amount"; Rec."HISaWF Amount")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
    }

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CopyBuyFromVendorFilter;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CopyBuyFromVendorFilter;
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
