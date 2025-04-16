tableextension 50169 HISProductionBOMLine extends "Production BOM Line"
{
    fields
    {
        modify("Quantity per")
        {
            trigger OnAfterValidate()
            begin
                CalcCostAmountAndTotalWeight();
            end;
        }
        field(50000; "HISUnit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                CalcCostAmountAndTotalWeight();
            end;
        }
        field(50001; "HISCost Amount"; Decimal)
        {
            Caption = 'Cost Amount';
            DataClassification = CustomerContent;
        }
        field(50002; "HISNet Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                CalcCostAmountAndTotalWeight();
            end;
        }
        field(50003; "HISTotal Weight"; Decimal)
        {
            Caption = 'Total Net Weight';
            DataClassification = CustomerContent;
        }
        field(50004; "HISDirect Unit Cost"; Decimal)
        {
            Caption = 'Direct Unit Cost';
            DataClassification = CustomerContent;
        }
        field(50005; "HISGross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CalcCostAmountAndTotalWeight();
            end;
        }
        field(50006; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total Gross Weight';
            DataClassification = CustomerContent;
        }
    }

    local procedure CalcCostAmountAndTotalWeight()
    begin
        Rec."HISCost Amount" := Rec."HISUnit Cost" * Rec."Quantity per";
        Rec."HISTotal Weight" := Rec."HISNet Weight" * Rec."Quantity per";
        Rec."HISTotal Gross Weight" := Rec."HISGross Weight" * Rec."Quantity per";
    end;
}
