pageextension 50207 "HISKVSPSAJob Documents FB" extends "KVSPSAJob Documents FB"
{
    // #1..39
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS122  2020-09-10  DAKO    100059501    New Field "No. of archived Purch. Orders"
    layout
    {
        addafter(PurchOrderNumber)
        {
            field("HISNo. of archived Purch. Orders"; Rec.HISNoOfArchivedPurchOrders)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
