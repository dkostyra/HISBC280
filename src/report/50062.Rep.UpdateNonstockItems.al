report 50062 "HISUpdate Nonstock Items"
{
    // HIS?
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/UpdateNonstockItems.rdlc';


    dataset
    {
        dataitem(Item; Item)
        {
            dataitem("Nonstock Item"; "Nonstock Item")
            {
                DataItemLink = "Vendor No." = FIELD("Vendor No."), "Vendor Item No." = FIELD("Vendor Item No.");
                DataItemTableView = SORTING("Vendor No.", "Vendor Item No.") WHERE(HISObsolete = CONST(false));

                trigger OnAfterGetRecord()
                begin
                    "Item No." := Item."No.";
                    Modify;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

