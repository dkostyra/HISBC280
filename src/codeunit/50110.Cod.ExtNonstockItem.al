codeunit 50110 "HISExt. Nonstock Item"
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5718, 'OnBeforeInsertEvent', '', false, false)]
    local procedure FillCreationTimeBeforeInsertNonStockItem(var Rec: Record "Nonstock Item"; RunTrigger: Boolean)
    begin
        if not RunTrigger then begin
            exit;
        end;
        Rec."HISCreation DateTime" := CurrentDateTime;
    end;
}

