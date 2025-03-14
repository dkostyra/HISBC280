reportextension 50001 HISPSACreatePurchaseDocFromPSP extends KVSPSACreatePurchaseDocFromPSP
{
    dataset
    {
        modify("KVSPSA Job Budget Line")
        {
            trigger OnAfterPreDataItem()
            var
                lastBudgetLine: Record "KVSPSA Job Budget Line";
                First: Boolean;
                UseActionPerShippingLociationErr: Label 'Budget lines with different Shipping locations cannot be created in one step. Please use the action multiple times.';
            begin
                First := true;
                // sorted by vendor no.
                if FindSet() then begin
                    repeat
                        if not First then
                            if lastBudgetLine."Purchase By Vendor" = "Purchase By Vendor" then
                                if (lastBudgetLine."HISShip-to Customer No." <> "HISShip-to Customer No.") or
                                     (lastBudgetLine."HISShip-to Vendor No." <> "HISShip-to Vendor No.") or
                                     (lastBudgetLine."HISShip-to Customer Address" <> "HISShip-to Customer Address") or
                                     (lastBudgetLine."HISShip-to Vendor Address" <> "HISShip-to Vendor Address") or
                                     (lastBudgetLine."HISShip-to Job Address" <> "HISShip-to Job Address") or
                                     (lastBudgetLine.HISShipmentMethodCode <> HISShipmentMethodCode)
                                then
                                    Error(UseActionPerShippingLociationErr);
                        First := false;
                        lastBudgetLine := "KVSPSA Job Budget Line";
                    until Next() = 0;

                    FindSet();
                end;
            end;
        }
    }
}