tableextension 50016 HISNonstockItemSetup extends "Nonstock Item Setup"
{
    fields
    {
        field(50000; "HISImport Price List update"; Boolean)
        {
            Caption = 'Import Price List update';
            DataClassification = CustomerContent;
            ToolTip = 'Creates or updates price lists for existing items when Nonstock Item Import with post processing Codeunit 50123 is executed. A new draft price list will be created in case no editable price list for this vendor was found. Deactivate for faster import.';
        }
        field(50001; "HISUpdate Price only"; Boolean)
        {
            Caption = 'Import Prices only';
            DataClassification = CustomerContent;
            ToolTip = 'Defines, how existing Nonstock Items will be updated. Is this Field is activated, only the Price Information will be updated on Nonstoch Items, otherwise all Fields will be updated. Activate for faster Import.';
        }
        field(50002; "HISConnect Item"; Boolean)
        {
            Caption = 'Connect exiting Items';
            DataClassification = CustomerContent;
            ToolTip = 'Is this Field activated, the System tries to find an existing Item for the Nonstock Item by filtering the Items by Vendor No. and Vendor Item No. Deactivate for faster Import.';
        }
    }
}
