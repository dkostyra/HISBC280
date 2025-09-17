tableextension 50089 "HISProd.Order Component" extends "Prod. Order Component"
{
    fields
    {
        modify("Item No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record Item;
            begin
                if Rec."Item No." = '' then
                    exit;
                Item.Get(Rec."Item No.");
                Rec.Validate(Weight, Item."Net Weight");
            end;
        }
        modify("Quantity per")
        {
            trigger OnAfterValidate()
            begin
                CalcTotalWeight();
            end;
        }
        modify(Weight)
        {
            trigger OnAfterValidate()
            begin
                CalcTotalWeight();
            end;
        }
        field(50000; "HISTotal Net Weight"; Decimal)
        {
            Caption = 'Total Net Weight';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    local procedure CalcTotalWeight()
    begin
        Rec."HISTotal Net Weight" := Rec.Weight * Rec."Quantity per";
    end;
}
