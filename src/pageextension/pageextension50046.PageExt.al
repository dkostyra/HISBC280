pageextension 50046 HISpageextension50046 extends "General Ledger Setup"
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
        modify("Bank Account Nos.")
        {
            Description = 'KVS - Moved to numbering group';
        }
        addafter("Use Legacy G/L Entry Locking")
        {
            field("Don't Update Doc. Date Auto."; "Don't Update Doc. Date Auto.")
            {
                Description = 'KVS New';
            }
        }
        addafter(General)
        {
            group(HISKVSNumberingGrp)
            {
                Caption = 'Numbering';
                Description = 'KVS New';
            }
        }
        addafter("Bank Account Nos.")
        {
            field("HISSales VAT Advance Notif. Nos."; "Sales VAT Advance Notif. Nos.")
            {
            }
            field("HISGuarantor Nos."; "Guarantor Nos.")
            {
                Description = 'HIS New';
            }
            field("HISGuarantee Statement Nos."; "Guarantee Statement Nos.")
            {
                Description = 'HIS New';
            }
            field("HISEquipment Nos."; "Equipment Nos.")
            {
            }
        }
        moveafter("VAT Rounding Type"; "Bill-to/Sell-to VAT Calc.")
    }
}

