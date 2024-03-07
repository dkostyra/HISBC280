tableextension 50281 "HISCRK Ledger Entry" extends "CRK Ledger Entry"
{
    fields
    {
        modify("Account No.")
        {
            TableRelation = "CRK Posted Account";
        }
    }
}
