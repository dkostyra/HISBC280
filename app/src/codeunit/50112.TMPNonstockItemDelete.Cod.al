codeunit 50112 "HISTMPNonstock Item Delete"
{

    trigger OnRun()
    var
        NonstockItem: Record "Nonstock Item";
    begin
        if confirm('Würth Katalogartikel löschen?', false) then begin
            NonstockItem.SetCurrentKey("Vendor No.", "Vendor Item No.");
            NonstockItem.SetRange("Vendor No.", '765006');
            if NonstockItem.FindSet() then
                repeat
                    NonstockItem.Delete(true);
                until NonstockItem.Next() = 0;
        end;
        Message('Alle Würth Katalogartikel gelöscht');
    end;
}
