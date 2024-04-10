pageextension 50044 "HISPurch. Cr. Memo Subform" extends "Purch. Cr. Memo Subform"
{
    // #1..67
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS203  2021-02-08  DAKO    200045378    New Field "Gen. Prod. Posting Group"
    // 002 HIS226  2021-03-09  DAKO    HIS226       New Field "Purch. Account"
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-10-06  stw  HOER99-1763  Add Advance Field (this subpage page is also used in CDC Document with image)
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
        addafter(ShortcutDimCode8)
        {
            // field("HISGen. Prod. Posting Group"; "Gen. Prod. Posting Group")
            // {
            //     
            // }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;

            }

            field(HISAdvance; Rec.KVSADVAdvance)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISAdvance Document Type"; Rec."KVSADVAdvance Document Type")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            // field("HISAdv. Source Type"; "Adv. Source Type")
            // {
            //     Editable = false;
            //     Visible = false;
            // }
            // field("HISAdv. Source No."; "Adv. Source No.")
            // {
            //     Editable = false;
            //     Visible = false;
            // }

            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addlast("F&unctions")
        {
            // TODO: HIS This function substitutes the modification on Field "KVSPSAPurch. Inv. Led. Entries" OnDrillDown (function KVSPSAShowPurchInvLederEntries) 
            // where the update of Work Package and Qty. (Base) is done before
            // The function returns an error if update is not possible
            action(HISUpdateWorkPackageAndQtyFromPurchInvLedgerEntry)
            {
                ApplicationArea = All;
                Caption = 'Update Work Package and Qty. from Purch. Inv. Ledger Entry';
                Image = RefreshLines;

                trigger OnAction()
                begin
                    Rec.UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry();
                end;
            }
        }
    }
}

