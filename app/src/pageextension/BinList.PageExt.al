pageextension 50150 "HISBin List" extends "Bin List"
{
    actions
    {
        addfirst(Processing)
        {
            action("HISFilter on Avail. Items")
            {
                ApplicationArea = All;
                Caption = 'Filter on Avail. Items';
                Image = FilterLines;

                trigger OnAction()
                begin
                    Rec.SetRange(Code);
                    FilterOnAvailableItem();
                    CurrPage.Update();
                end;
            }
        }
        addlast(Category_New)
        {
            actionref("HISFilter on Avail. Items_Promoted"; "HISFilter on Avail. Items")
            {
            }
        }
    }

    local procedure FilterOnAvailableItem()
    var
        Bin: Record Bin;
        BinCont: Record "Bin Content";
        Item: Record Item;
        BinFilter: Text[500];
    begin
        if not Item.Get(Rec.GetFilter("Item Filter")) then
            exit;
        Bin.SetRange("Location Code", Rec.GetFilter("Location Code"));
        Bin.SetFilter("Item Filter", Item."No.");
        if not Bin.FindSet() then
            exit;
        BinCont.SetAutoCalcFields("Quantity (Base)");

        repeat
            BinCont.SetRange("Location Code", Rec.GetFilter("Location Code"));
            BinCont.SetRange("Bin Code", Bin.Code);
            BinCont.SetRange("Item No.", Item."No.");
            if BinCont.FindSet() then
                repeat
                    if BinCont."Quantity (Base)" > 0 then
                        if BinFilter = '' then
                            BinFilter := BinCont."Bin Code"
                        else
                            if StrPos(BinFilter, BinCont."Bin Code") = 0 then
                                BinFilter := CopyStr(BinFilter + '|' + BinCont."Bin Code", 1, MaxStrLen(BinFilter));
                until BinCont.Next() = 0;
        until Bin.Next() = 0;
        Rec.SetRange(Code);
        Rec.SetFilter(Code, BinFilter);
    end;
}
