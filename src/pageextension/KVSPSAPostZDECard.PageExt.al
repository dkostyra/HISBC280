pageextension 50248 "HISKVSPSAPost. ZDE-Card" extends "KVSPSAPost. ZDE-Card"
{
    // #1..26
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     85           Hide Reason Absence
    layout
    {
        modify(ReasonAbsenceCode)
        {
            Description = 'KVS Visible FALSe';
            Visible = false;
        }
    }
}
