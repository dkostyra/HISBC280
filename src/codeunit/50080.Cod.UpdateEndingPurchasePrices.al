codeunit 50080 "Update Ending Purchase Prices"
{
    trigger OnRun()
    var
        Item: Record Item;
#pragma warning disable AL0432
        PurchPrice: Record KVSKBAPurchasePrice; //"Purchase Price";        // TODO NewPriceLogic
        SalesPrice: Record KVSKBASalesPrice; //"Sales Price";        // TODO NewPriceLogic
#pragma warning restore AL0432
        Vendor: Record Vendor;
        MyStartingDate: Date;
    begin
        Item.SetRange(Blocked, false);
        Item.SetFilter("Vendor No.", '<>%1', '');
        if Item.FindSet() then
            repeat
                if Vendor.Get(Item."Vendor No.") then begin
                    PurchPrice.Reset();
                    PurchPrice.SetRange("Item No.", Item."No.");
                    PurchPrice.SetRange("Vendor No.", Vendor."No.");
                    PurchPrice.SetFilter("Starting Date", '<>%1', 0D);
                    if PurchPrice.FindLast() then
                        MyStartingDate := PurchPrice."Starting Date"
                    else
                        MyStartingDate := 0D;

                    if MyStartingDate <> 0D then begin
                        PurchPrice.SetFilter("Starting Date", '<%1|%2', MyStartingDate, 0D);
                        PurchPrice.SetFilter("Ending Date", '%1', 0D);
                        if PurchPrice.FindLast() then
                            repeat
                                PurchPrice."Ending Date" := CalcDate('<-1D>', MyStartingDate);
                                PurchPrice.Modify();
                            until PurchPrice.Next(-1) = 0;
                    end;
                end;
            until Item.Next() = 0;
        // Calculate Sales Price
        PurchPrice.Reset();
        PurchPrice.SetRange("Price Descended From Item", true);
        if PurchPrice.FindSet(true) then
            if Confirm('%1 Verkaufspreise berechnen?', true, PurchPrice.Count) then
                repeat
                    if Item.Get(PurchPrice."Item No.") then
                        if Item."Profit %" <> 0 then begin
                            SalesPrice.SetRange("Item No.", PurchPrice."Item No.");
                            SalesPrice.SetRange("Variant Code", PurchPrice."Variant Code");
                            SalesPrice.SetRange("Unit of Measure Code", PurchPrice."Unit of Measure Code");
                            SalesPrice.SetRange("Currency Code", PurchPrice."Currency Code");
                            if SalesPrice.FindSet(true) then
                                repeat
                                    SalesPrice."Ending Date" := CalcDate('<-1D>', PurchPrice."Starting Date");
                                    SalesPrice.Modify();
                                until SalesPrice.Next() = 0;
                            SalesPrice.Reset();
                            SalesPrice.Init();
                            SalesPrice.Validate("Item No.", PurchPrice."Item No.");
                            SalesPrice."Sales Type" := SalesPrice."Sales Type"::"All Customers";
                            SalesPrice."Starting Date" := PurchPrice."Starting Date";
                            SalesPrice."Currency Code" := PurchPrice."Currency Code";
                            SalesPrice."Variant Code" := PurchPrice."Variant Code";
                            SalesPrice."Unit of Measure Code" := PurchPrice."Unit of Measure Code";
                            SalesPrice.Validate("Unit Price", PurchPrice."Direct Unit Cost" + ((PurchPrice."Direct Unit Cost" / 100) * Item."Profit %"));
                            if not SalesPrice.Insert() then
                                SalesPrice.Modify();

                            Item."HISLatest Direct Unit Cost" := PurchPrice."Direct Unit Cost";
                            Item."HISLatest Unit Price" := SalesPrice."Unit Price";
                            Item.Modify();
                        end;
                    PurchPrice."Price Descended From Item" := false;
                    PurchPrice.Modify();
                until PurchPrice.Next() = 0;
    end;
}
