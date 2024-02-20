report 50062 "HISUpdate Nonstock Items"
{
    ApplicationArea = All;
    Caption = 'HISUpdate Nonstock Items';
    // HIS?
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/UpdateNonstockItems.rdlc';
    dataset
    {
        dataitem(Item; Item)
        {
            dataitem("Nonstock Item"; "Nonstock Item")
            {
                DataItemLink = "Vendor No." = field("Vendor No."), "Vendor Item No." = field("Vendor Item No.");
                DataItemTableView = sorting("Vendor No.", "Vendor Item No.") where(HISObsolete = const(false));

                trigger OnAfterGetRecord()
                begin
                    "Item No." := Item."No.";
                    Modify();
                end;
            }
        }
    }

    labels
    {
    }
}
