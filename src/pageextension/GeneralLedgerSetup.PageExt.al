pageextension 50046 "HISGeneral Ledger Setup" extends "General Ledger Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     712          New Field: "Don't update Doc. Date auto."
    //                                      New Group "Numbering"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS317  21-09-08    DAKO    200053195    New Fields "Guarantee Statement Nos.", "Guarantor Nos."
    // 002 HIS     22-01-03    DAKO                 New Field "Sales VAT Notification Nos."
    // 003 HIS     22-03-11    DAKO                 New Field "Equipment Nos."
    layout
    {
        addafter("Bank Account Nos.")
        {
            field("Don't Update Doc. Date Auto."; Rec."Don't Update Doc. Date Auto.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }

            group(HISKVSNumberingGrp)
            {
                Caption = 'Numbering';
                Description = 'KVS New';
            }
            // ToDo : Elster Integration

            field("HISSales VAT Advance Notif. Nos."; Rec."Sales VAT Advance Notif. Nos.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantor Nos."; Rec."HISGuarantor Nos.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISGuarantee Statement Nos."; Rec."HISGuarantee Statement Nos.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISEquipment Nos."; Rec."HISEquipment Nos.")
            {
                ApplicationArea = All;
            }
        }
        //moveafter("VAT Rounding Type"; "Bill-to/Sell-to VAT Calc.")
    }
}
