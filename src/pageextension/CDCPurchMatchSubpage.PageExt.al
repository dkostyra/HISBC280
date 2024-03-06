#pragma implicitwith disable
pageextension 50650 "HISCDC Purch. Match Subpage" extends "CDC Purch. Match Subpage"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-22  stw     803/HIS004   Work Package implemented
    //                 PSC     HOER46-5     Added Column: Quantity
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS142  2020-10-27  DAKO    100061406    New Field "Vendor Item No."
    // 002 HIS211  2021-02-24  DAKO    200046313    New Field "Line No."
    layout
    {
        addafter("Document No.")
        {
            field("HISLine No."; Rec."Line No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
                Visible = false;
            }
        }
        addafter("Outstanding Quantity")
        {
            field(HISQuantity; Rec.Quantity)
            {
                ApplicationArea = All;
                BlankZero = true;
                Editable = false;
                Style = Strong;
                StyleExpr = IsStrong;
            }
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Job No.")
        {
            field("HISWork Package Code"; Rec."KVSPSAWork Package Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
