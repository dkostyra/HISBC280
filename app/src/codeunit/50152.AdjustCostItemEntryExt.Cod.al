codeunit 50152 AdjustCostItemEntryExt
{
    [EventSubscriber(ObjectType::Report, Report::"Adjust Cost - Item Entries", OnBeforePreReport, '', false, false)]
    local procedure SetAdjustItemCostsFilter(ItemNoFilter: Text[250]; var Item: Record Item)
    begin
        IF NOT GuiAllowed THEN begin
            IF ItemNoFilter = '' then
                Item.SetFilter("No.", '<>%1', '1000')
            else
                Item.SetFilter("No.", '%1&%2', ItemNoFilter, '<>1000');
        end;
    end;


}
