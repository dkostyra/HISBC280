pageextension 50043 "HISPurchase Quote Subform" extends "Purchase Quote Subform"
{
    // #1..81
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS203  2021-02-08  DAKO    200045378    New Field "Gen. Prod. Posting Group"
    // 002 HIS226  2021-03-09  DAKO    HIS226       New Field "Purch. Account"
    // 003 HIS     2022-07-14  DAKO                 New Fields "Vendor Item No.", "Planned, Requested, Promised Receipt Date"
    // 004 HIS     2022-11-30  DAKO                 New Field "Description 2"
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
        // modify("Lead Time Calculation")
        // {
        //     Visible = false;
        // }
        // addafter("Cross-Reference No.")
        // {
        //     field("HISVendor Item No."; Rec."Vendor Item No.")
        //     {
        //         Visible = false;
        //     }
        // }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Location Code")
        {
            field("HISRequested Receipt Date"; Rec."Requested Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPlanned Receipt Date"; Rec."Planned Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPromised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(ShortcutDimCode8)
        {
            field("HISGen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = All;
            }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
            }
        }
    }
}

