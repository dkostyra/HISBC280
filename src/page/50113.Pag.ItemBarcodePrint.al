page 50113 "HISItem Barcode Print"
{
    Caption = 'Barcode Print';
    PageType = List;
    SourceTable = "Barcode flag";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Barcode; Barcode)
                {
                    TableRelation = Item;
                }
                field(Quantity; TableID)
                {
                    Caption = 'Quantity';
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(ItemLabel)
            {
                Caption = 'Item Label';
                Description = 'kvs004.nu';
                Image = PrintCheck;
                Promoted = true;

                trigger OnAction()
                var
                    ItemLoc: Record Item;
                    i: Integer;
                    j: Integer;
                begin
                    SetFilter(TableID, '>%1', 0);
                    if FindSet then
                        repeat
                            ItemLoc.Get(Barcode);
                            ItemLoc.SetRecFilter;
                            j := TableID;
                            for i := 1 to j do begin
                                REPORT.RunModal(REPORT::"Item Label", false, false, ItemLoc);
                                j += 1;
                            end;
                        until Next = 0;
                end;
            }
        }
    }

    var
        iQty: Integer;

    [Scope('Internal')]
    procedure SetItems(var pItem: Record Item)
    begin
        if pItem.FindSet then
            repeat
                Init;
                Barcode := pItem."No.";
                SessionID := 0;
                TableID := 1;
                Insert;
            until pItem.Next = 0;
    end;
}

