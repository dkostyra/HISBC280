#pragma implicitwith disable
page 50113 "HISItem Barcode Print"
{
    Caption = 'Barcode Print';
    PageType = List;
    SourceTable = "HISBarcode flag";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Barcode; Rec.Barcode)
                {
                    TableRelation = Item;
                }
                field(Quantity; Rec.TableID)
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
                    Rec.SetFilter(TableID, '>%1', 0);
                    if Rec.FindSet then
                        repeat
                            ItemLoc.Get(Rec.Barcode);
                            ItemLoc.SetRecFilter;
                            j := Rec.TableID;
                            for i := 1 to j do begin
                                REPORT.RunModal(REPORT::"HISItem Label", false, false, ItemLoc);
                                j += 1;
                            end;
                        until Rec.Next = 0;
                end;
            }
        }
    }

    var
        iQty: Integer;

    internal procedure SetItems(var pItem: Record Item)
    begin
        if pItem.FindSet then
            repeat
                Rec.Init;
                Rec.Barcode := pItem."No.";
                Rec.SessionID := 0;
                Rec.TableID := 1;
                Rec.Insert;
            until pItem.Next = 0;
    end;
}

#pragma implicitwith restore

