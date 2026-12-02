codeunit 50099 HISExtSalesHeader
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSalesLineInsert, '', false, false)]
    local procedure SetAdditionalFieldsOnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        if SalesLine.IsTemporary then
            exit;
        if SalesLine.Type = SalesLine.Type::" " then
            exit;
        SalesLine."HISCustomer Reference" := TempSalesLine."HISCustomer Reference";
        SalesLine.KVSPSAEntryNoJobPaymPlanEntry := TempSalesLine.KVSPSAEntryNoJobPaymPlanEntry;

        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
        if (SalesLine."KVSADVEntry No. Planning Entry" <> 0) or
            (SalesLine."KVSADVEntry No. Advance Entry" <> 0)
        then begin
            SalesLine.Description := TempSalesLine.Description;
            SalesLine."Description 2" := TempSalesLine."Description 2";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterUpdateSellToCust, '', false, false)]
    local procedure SetHISCompanyContactNoOnAfterUpdateSellToCust(var SalesHeader: Record "Sales Header"; Contact: Record Contact)
    begin
        if SalesHeader.IsTemporary then
            exit;
        if Contact.Type = Contact.Type::Company then
            SalesHeader."HISCompany Contact No." := Contact."No."
        else
            SalesHeader."HISCompany Contact No." := Contact."Company No.";
    end;
    /*
        [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterRecreateSalesLine, '', false, false)]
        local procedure HISOnAfterRecreateSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary; var SalesHeader: Record "Sales Header")
        var
            BinContent: Record "Bin Content";
            Bin: Record Bin;
        begin
            if SalesLine.Type = SalesLine.Type::Item then begin
                if TempSalesLine."Location Code" <> '' then
                    SalesLine.Validate("Location Code", TempSalesLine."Location Code");
                if TempSalesLine."Bin Code" <> '' then
                    if UseBinContent(SalesLine) then begin
                        BinContent.SetRange("Location Code", SalesLine."Location Code");
                        BinContent.SetRange("Bin Code", TempSalesLine."Bin Code");
                        BinContent.SetRange("Item No.", SalesLine."No.");
                        BinContent.SetRange("Variant Code", SalesLine."Variant Code");
                        if not BinContent.IsEmpty() then
                            SalesLine.Validate("Bin Code", TempSalesLine."Bin Code");
                    end else
                        if Bin.Get(SalesLine."Location Code", TempSalesLine."Bin Code") then
                            SalesLine.Validate("Bin Code", TempSalesLine."Bin Code");
            end;
        end;

        local procedure UseBinContent(SalesLine: Record "Sales Line"): Boolean
        begin
            exit(
                (SalesLine."Document Type" in [SalesLine."Document Type"::Order, SalesLine."Document Type"::Invoice]) and
                (SalesLine.Quantity >= 0) and
                (SalesLine."Qty. to Asm. to Order (Base)" = 0)
                or
                (SalesLine."Document Type" in [SalesLine."Document Type"::"Return Order", SalesLine."Document Type"::"Credit Memo"]) and
                (SalesLine.Quantity < 0)
            );
        end;
        */
}
