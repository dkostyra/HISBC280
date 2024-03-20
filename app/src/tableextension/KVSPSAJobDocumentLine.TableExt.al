tableextension 50149 "HISKVSPSAJobDocumentLine" extends "KVSPSAJob Document Line"
{
    fields
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            begin
                CalcTotalGrossWeight();
            end;
        }
        modify("Gross Weight")
        {
            trigger OnAfterValidate()
            begin
                CalcTotalGrossWeight();
            end;
        }
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total gross weight';
            DataClassification = CustomerContent;
            Editable = false;
            DecimalPlaces = 0 : 5;
        }
    }

    local procedure CalcTotalGrossWeight()
    begin
        Rec."HISTotal Gross Weight" := Round(Rec.Quantity * Rec."Gross Weight", 0.00001);
    end;
}