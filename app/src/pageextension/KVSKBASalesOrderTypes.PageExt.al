pageextension 50306 HISKVSKBASalesOrderTypes extends KVSKBASalesOrderTypes
{
    layout
    {
        addlast(Control5048752)
        {
            field(HISHandymanOrderType; Rec.HISHandymanOrderType)
            {
                ApplicationArea = All;
            }
            field(HISKVSPSAJobType; Rec.HISKVSPSAJobType)
            {
                ApplicationArea = All;
            }
        }
    }
}