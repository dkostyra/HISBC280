tableextension 50149 HISKVSPSAJobDocumentLine extends "KVSPSAJob Document Line"
{
    fields
    {
        modify("Gross Weight")
        {
            trigger OnAfterValidate()
            begin
                CalcTotalGrossWeight();
            end;
        }
        modify(Quantity)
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
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(50004; "HISStepDescription"; Text[100])
        {
            Caption = 'Step Description';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(KVSPSAStep.Description where(Code = field("Step Code"),
                                                                "Job No." = field("Job No.")));
        }
    }

    local procedure CalcTotalGrossWeight()
    begin
        Rec."HISTotal Gross Weight" := Round(Rec.Quantity * Rec."Gross Weight", 0.00001);
    end;
}