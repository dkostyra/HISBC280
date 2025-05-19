pageextension 50147 HISNonstockItemSetup extends "Catalog Item Setup"
{
    layout
    {
        addafter(General)
        {
            group(HISImport)
            {

                field("HISImport Price List update"; Rec."HISImport Price List update")
                {
                    ApplicationArea = All;
                }
                field("HISUpdate Price only"; Rec."HISUpdate Price only")
                {
                    ApplicationArea = all;
                }
                field("HISConnect Item"; Rec."HISConnect Item")
                {
                    ApplicationArea = All;
                }
            }

        }
    }
}
