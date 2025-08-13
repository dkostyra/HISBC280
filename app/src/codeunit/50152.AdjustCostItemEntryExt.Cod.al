codeunit 50152 HISAdjustCostItemEntryExt
{
    [EventSubscriber(ObjectType::Report, Report::"Adjust Cost - Item Entries", OnBeforePreReport, '', false, false)]
    local procedure SetAdjustItemCostsFilter(ItemNoFilter: Text[250]; var Item: Record Item)
    begin
        if not GuiAllowed then
            if ItemNoFilter = '' then
                Item.SetFilter("No.", '<>%1', '1000')
            else
                Item.SetFilter("No.", '%1&%2', ItemNoFilter, '<>1000');
    end;
}
