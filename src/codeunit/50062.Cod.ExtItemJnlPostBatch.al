codeunit 50062 "HISExt. Item Jnl.-Post Batch"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS066  2020-04-02  DAKO    100052905    Update Shelf No. with New Bin Code
    // 002 HIS066  2020-05-13  DAKO    100052905    Check New Bin Code - not New Location code
    // 003 HIS     2022-08-31  DAKO    HIS          Set default Bin Content to new Bin
    // 
    // // Note by STW: a question during the posting process my lead to long locks.
    // --> HIS.DAKO: No question necessary because of Setup, commented out.


    trigger OnRun()
    begin
    end;

    var
        UpdateShelfQst: Label 'Do you want to update Shelf No. (Default Bin) of Item %1 from %2 to %3?';

    [EventSubscriber(ObjectType::Codeunit, 23, 'OnAfterPostWhseJnlLine', '', false, false)]
    local procedure UpdateShelfAfterPostWhseJnlLine(ItemJournalLine: Record "Item Journal Line"; CommitIsSuppressed: Boolean)
    var
        InventorySetupLoc: Record "Inventory Setup";
        ItemLoc: Record Item;
        BinContent: Record "Bin Content";
    begin
        if ItemJournalLine."Entry Type" <> ItemJournalLine."Entry Type"::Transfer then begin
            exit;
        end;

        if ItemLoc.Get(ItemJournalLine."Item No.") then begin
            InventorySetupLoc.Get();
            if (InventorySetupLoc."HISUpdate Shelf No.") and
                (ItemLoc."Shelf No." <> ItemJournalLine."New Bin Code") and
                (ItemJournalLine."New Bin Code" <> '')
            then begin
                if StrPos(ItemJournalLine."New Bin Code", InventorySetupLoc."HISLocation Filter Shelf Update") = 0 then begin
                    //IF CONFIRM(UpdateShelfQst,TRUE,ItemLoc."No.",ItemLoc."Shelf No.",ItemJournalLine."New Bin Code") THEN BEGIN
                    ItemLoc."Shelf No." := ItemJournalLine."New Bin Code";
                    ItemLoc.Modify(false);
                    BinContent.Get(ItemJournalLine."New Bin Code");
                    BinContent.Default := true;
                    BinContent.Modify;
                    if BinContent.Get(ItemJournalLine."Bin Code") then begin
                        BinContent.Default := false;
                        BinContent.Modify;
                    end;
                end;
            end;
        end;
    end;
}

