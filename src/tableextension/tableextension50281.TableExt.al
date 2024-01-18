tableextension 50281 HIStableextension50281 extends "CRK Ledger Entry"
{
    fields
    {
        modify("Account No.")
        {
            TableRelation = "CRK Posted Account";
        }
    }
}

