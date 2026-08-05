codeunit 50101 HISExtSalesLine
{
    SingleInstance = true;

    var
        TempSalesLineBinCode: Record "Sales Line" temporary;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeRecreateSalesLines, '', false, false)]
    local procedure SaveBinCodesOnBeforeRecreateSalesLines(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        TempSalesLineBinCode.Reset();
        TempSalesLineBinCode.DeleteAll();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("Location Code", '<>%1', '');
        if SalesLine.FindSet() then
            repeat
                TempSalesLineBinCode := SalesLine;
                TempSalesLineBinCode.Insert();
            until SalesLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterRecreateSalesLines, '', false, false)]
    local procedure RestoreBinCodesOnAfterRecreateSalesLines(var SalesHeader: Record "Sales Header"; ChangedFieldName: Text[100])
    var
        SalesLine: Record "Sales Line";
        Item: Record Item;
        BinContent: Record "Bin Content";
    begin
        if TempSalesLineBinCode.IsEmpty() then
            exit;
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true) then
            repeat
                if TempSalesLineBinCode.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.") then begin
                    SalesLine."Location Code" := TempSalesLineBinCode."Location Code";
                    if Item.Get(SalesLine."No.") then
                        if Item.Type = Item.Type::Inventory then
                            SalesLine."Bin Code" := TempSalesLineBinCode."Bin Code"
                        else
                            SalesLine."Bin Code" := '';
                    SalesLine.Modify();
                end;
            /*
            if (SalesHeader."Location Code" = '') and (SalesLine."Location Code" = '') then begin
                SalesLine."Location Code" := TempSalesLineBinCode."Location Code";
                SalesLine."Bin Code" := TempSalesLineBinCode."Bin Code";
                SalesLine.Modify();
            end else
                if TempSalesLineBinCode."Location Code" = SalesLine."Location Code" then
                    if (TempSalesLineBinCode."Bin Code" <> '') and
                       (SalesLine."Bin Code" = '') and
                       (not BinContent.Get(SalesLine."Location Code", TempSalesLineBinCode."Bin Code", SalesLine."No.", SalesLine."Variant Code", SalesLine."Unit of Measure Code") or
                       not BinContent.Default)
                    then begin
                        SalesLine."Bin Code" := TempSalesLineBinCode."Bin Code";
                        SalesLine.Modify();
                    end;
*/
            until SalesLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateTypeOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeCheckPrintLineInTabSalesLine, '', false, false)]
    local procedure SkipPrintLineCheckOnBeforeCheckPrintLineInTabSalesLine(var IsHandled: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        SalesSetup.SetLoadFields(HISAllownottoprintSalesLines);
        SalesSetup.Get();
        if SalesSetup.HISAllownottoprintSalesLines then
            IsHandled := true;
    end;
}
