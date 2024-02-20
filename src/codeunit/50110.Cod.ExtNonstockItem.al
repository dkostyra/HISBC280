codeunit 50110 "HISExt. Nonstock Item"
{
    [EventSubscriber(ObjectType::Table, Database::"Nonstock Item", 'OnBeforeInsertEvent', '', false, false)]
    local procedure FillCreationTimeBeforeInsertNonStockItem(var Rec: Record "Nonstock Item"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;
        Rec."HISCreation DateTime" := CurrentDateTime;
    end;
}
