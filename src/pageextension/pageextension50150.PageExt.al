#pragma implicitwith disable
pageextension 50150 HISpageextension50150 extends "Bin List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS077  2020-04-29  DAKO                 New Action to put a filter on Bins with Qty.
    actions
    {
        addfirst(Processing)
        {
            action("HISFilter on Avail. Items")
            {
                ApplicationArea = All;
                Caption = 'Filter on Avail. Items';
                Description = 'His NEw';
                Image = FilterLines;
                Promoted = true;

                trigger OnAction()
                begin
                    // HIS077.DAKO++
                    Rec.SetRange(Code);
                    FilterOnAvailableItem();
                    CurrPage.Update();
                    // HIS077.DAKO--
                end;
            }
        }
    }

    local procedure _HISf_()
    begin
    end;

    local procedure FilterOnAvailableItem()
    var
        lBin: Record Bin;
        BinCont: Record "Bin Content";
        Item: Record Item;
        lBinFilter: Text[500];
    begin
        // HIS077.DAKO++
        if not Item.Get(Rec.GetFilter("Item Filter")) then
            exit;
        lBin.SetRange("Location Code", Rec.GetFilter("Location Code"));
        lBin.SetFilter("Item Filter", Item."No.");
        if not lBin.FindSet() then
            exit;
        BinCont.SetAutoCalcFields("Quantity (Base)");

        repeat
            BinCont.SetRange("Location Code", Rec.GetFilter("Location Code"));
            BinCont.SetRange("Bin Code", lBin.Code);
            BinCont.SetRange("Item No.", Item."No.");
            if BinCont.FindSet() then
                repeat
                    if BinCont."Quantity (Base)" > 0 then
                        if lBinFilter = '' then
                            lBinFilter := BinCont."Bin Code"
                        else
                            if StrPos(lBinFilter, BinCont."Bin Code") = 0 then
                                lBinFilter := lBinFilter + '|' + BinCont."Bin Code";
                until BinCont.Next() = 0;
        until lBin.Next() = 0;
        Rec.SetRange(Code);
        Rec.SetFilter(Code, lBinFilter);
        // HIS077.DAKO--
    end;
}

#pragma implicitwith restore
