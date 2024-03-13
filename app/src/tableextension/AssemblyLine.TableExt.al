tableextension 50061 "HISAssembly Line" extends "Assembly Line"
{
    fields
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                CalcTotalWeight();
            end;
        }
        modify("Unit Cost")
        {
            trigger OnAfterValidate()
            begin
                CalcTotalWeight();
            end;
        }
        field(50000; "HISNet Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                CalcTotalWeight();
            end;
        }
        field(50001; "HISTotal Weight"; Decimal)
        {
            Caption = 'Total Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
    }

    local procedure CalcTotalWeight()
    begin
        Rec."HISTotal Weight" := Rec."HISNet Weight" * Rec.Quantity;
    end;
}
