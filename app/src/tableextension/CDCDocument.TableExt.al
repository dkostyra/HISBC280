// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-02  AnMa    200186187   New Object

tableextension 50119 "HISCDC Document" extends "CDC Document"
{
    fields
    {
        field(50000; "HISProcessed by UserID"; Text[50])
        {
            Caption = 'Processed by UserID';
            Editable = false;
            TableRelation = "User Setup";
            DataClassification = ToBeClassified;
        }
    }
}
