pageextension 50079 "HISItem Reclass. Journal" extends "Item Reclass. Journal"
{
    actions
    {
        addafter("Get Bin Content")
        {
            action(HIS_SetStandardBin)
            {
                ApplicationArea = All;
                Caption = 'Set Standard Bin';
                Image = Bin;

                trigger OnAction()
                var
                    rItem: Record Item;
                    rItemJnlLine: Record "Item Journal Line";
                begin
                    if not Confirm(HIS_UpdateBinCodeQst, true) then
                        exit;
                    rItemJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
                    rItemJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    if rItemJnlLine.FindSet(true) then
                        repeat
                            if rItem.Get(rItemJnlLine."Item No.") then begin
                                rItemJnlLine."New Bin Code" := rItem."Shelf No.";
                                rItemJnlLine.Modify();
                            end;
                        until rItemJnlLine.Next() = 0;
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(HIS_SetStandardBin_Promoted; HIS_SetStandardBin)
            {
            }
        }
    }

    var
        HIS_UpdateBinCodeQst: Label 'Do you really want to update New Bin Code from Item Card?';
}
