tableextension 50022 "HISItem Vendor" extends "Item Vendor"
{

    fields
    {
        modify("Vendor No.")
        {
            trigger OnAfterValidate()
            begin
                CalcFields("HISVendor Name");
            end;
        }
        field(50000; "HISVendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';

            Editable = false;
            FieldClass = FlowField;
        }
    }
}
