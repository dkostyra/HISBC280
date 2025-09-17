pageextension 50306 HISKVSKBASalesOrderTypes extends KVSKBASalesOrderTypes
{
    layout
    {
        addlast(Content)
        {
            field(HISHandymanOrderType; Rec.HISHandymanOrderType)
            {
                ApplicationArea = All;
                Caption = 'Handyman Order Type', Comment = 'Handyman Auftragstyp';
            }
        }
    }
}