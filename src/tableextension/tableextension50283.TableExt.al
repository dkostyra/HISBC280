tableextension 50283 HIStableextension50283 extends "CRK Posted Account"
{
    // #1..16
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    fields
    {
        // field(750; HISPeriodendFormula; DateFormula)
        // {
        //     Caption = 'Periodend';
        //     InitValue = '1M';
        // }
        field(95000; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
}

