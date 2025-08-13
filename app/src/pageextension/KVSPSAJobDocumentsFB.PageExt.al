pageextension 50207 HISKVSPSAJobDocumentsFB extends "KVSPSAJob Documents FB"
{
    layout
    {
        addafter(SalesOrdersNumber)
        {
            field(HISNoOfArchivedSalesQuotes; Rec.HISNoOfArchivedSalesQuotes)
            {
                ApplicationArea = All;
            }
            field(HISNoOfArchivedSalesOrders; Rec.HISNoOfArchivedSalesOrders)
            {
                ApplicationArea = All;
            }
        }
        addafter(PurchOrderNumber)
        {
            field(HISNoOfArchivedPurchOrders; Rec.HISNoOfArchivedPurchOrders)
            {
                ApplicationArea = All;
            }
        }
    }
}
