codeunit 50080 HISUpdateEndingPurchasePrices
{
    trigger OnRun()
    var
        Item: Record Item;
#pragma warning disable AL0432 // OldPriceLogic
        PurchPrice: Record "Price List Line";
        SalesPrice: Record "Price List Line";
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
                    PurchPrice.SetRange("Source Type", enum::"Price Source Type"::Vendor);
                    PurchPrice.SetRange("Source No.", Item."No.");
                    PurchPrice.SetRange("Asset Type", enum::"Price Asset Type"::Item);
                    PurchPrice.SetRange("Asset No.", Vendor."No.");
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
        Commit();
        // Calculate Sales Price
        PurchPrice.Reset();
        PurchPrice.SetRange("HISPrice Imported", true);
        if PurchPrice.FindSet(true) then
            if Confirm('%1 Verkaufspreise berechnen?', true, PurchPrice.Count) then
                repeat
                    if Item.Get(PurchPrice."Source No.") then
                        if Item."Profit %" <> 0 then begin
                            SalesPrice.SetRange("Asset Type", enum::"Price Asset Type"::Item);
                            SalesPrice.SetRange("Asset No.", PurchPrice."Asset No.");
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
                            SalesPrice.Validate("Asset Type", enum::"Price Asset Type"::Item);
                            SalesPrice.Validate("Asset No.", PurchPrice."Asset No.");
                            SalesPrice."Source Type" := enum::"Price Source Type"::"All Customers";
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
                    PurchPrice."HISPrice imported" := false;
                    PurchPrice.Modify();
                until PurchPrice.Next() = 0;
    end;
}
