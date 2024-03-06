#pragma implicitwith disable
pageextension 50079 "HISItem Reclass. Journal" extends "Item Reclass. Journal"
{
    // #1..21
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS136  2020-10-14  DAKO    100061050    New Action to set New Bin Code
    actions
    {
        addafter("Get Bin Content")
        {
            action(HIS_SetStandardBin)
            {
                ApplicationArea = All;
                Caption = 'Set Standard Bin';
                Description = 'HIS New';
                Image = Bin;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    rItem: Record Item;
                    rItemJnlLine: Record "Item Journal Line";
                begin
                    // HIS136.DAKO++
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
                    // HIS136.DAKO--
                end;
            }
        }
    }

    var
        HIS_UpdateBinCodeQst: Label 'Do you really want to update New Bin Code from Item Card?';
}

#pragma implicitwith restore
