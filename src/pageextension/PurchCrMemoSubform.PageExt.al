#pragma implicitwith disable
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
        addafter(ShortcutDimCode8)
        {
            // field("HISGen. Prod. Posting Group"; "Gen. Prod. Posting Group")
            // {
            //     Description = 'HIS New';
            // }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
                Description = 'HIS New';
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
}

#pragma implicitwith restore
