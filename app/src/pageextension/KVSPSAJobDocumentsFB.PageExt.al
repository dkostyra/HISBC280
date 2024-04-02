pageextension 50207 HISKVSPSAJobDocumentsFB extends "KVSPSAJob Documents FB"
{
    layout
    {
        addafter(PurchOrderNumber)
        {
            field(HISNoOfArchivedPurchOrders; Rec.HISNoOfArchivedPurchOrders)
            {
                ApplicationArea = All;
            }
        }
    }
}
