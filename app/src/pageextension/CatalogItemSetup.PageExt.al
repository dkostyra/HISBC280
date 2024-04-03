pageextension 50134 HISCatalogItemSetup extends "Catalog Item Setup"
{
    layout
    {
        addlast(General)
        {
            field("HISItem Nos."; Rec."HISItem Nos.")
            {
                ApplicationArea = All;
                ShowMandatory = Rec."No. Format" = Enum::"Nonstock Item No. Format"::HISItemNoSeries;
            }
        }
    }
}
