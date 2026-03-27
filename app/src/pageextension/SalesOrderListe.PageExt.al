// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-25  AnMa    200182901   new Object

pageextension 50323 "HISSales Order Liste" extends "Sales Order List"
{
    layout
    {
        addafter("Your Reference")
        {
            field(HISKVSKBASalesOrderType; Rec.KVSKBASalesOrderType)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}