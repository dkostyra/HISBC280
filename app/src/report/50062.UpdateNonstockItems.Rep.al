report 50062 "HISUpdate Nonstock Items"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Update Nonstock Items';
    ProcessingOnly = true;
    dataset
    {
        dataitem(Item; Item)
        {
            dataitem(NonstockItem; "Nonstock Item")
            {
                DataItemLink = "Vendor No." = field("Vendor No."), "Vendor Item No." = field("Vendor Item No.");
                DataItemTableView = sorting("Vendor No.", "Vendor Item No.") where(HISObsolete = const(false));

                trigger OnAfterGetRecord()
                begin
                    NonstockItem."Item No." := Item."No.";
                    NonstockItem.Modify();
                end;
            }
        }
    }
}
