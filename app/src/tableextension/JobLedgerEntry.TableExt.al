tableextension 50039 "HISJob Ledger Entry" extends "Job Ledger Entry"
{
    fields
    {
        field(50000; "HISPrice Source Document No."; Code[20])
        {
            Caption = 'Price Source Document No.';
            DataClassification = CustomerContent;
            TableRelation = "Purch. Inv. Header";
            ValidateTableRelation = false;
        }
        field(50001; "HISCommission Posted"; Boolean)
        {
            Caption = 'Commission Posted';
            DataClassification = CustomerContent;
        }
        field(50002; "HISPosted Purch. Inv. No."; Code[20])
        {
            CalcFormula = lookup("KVSPSAPurch. Inv. Ledger Entry"."Document No." where("Entry No." = field("KVSPSAPurch. Inv. Ledg. Entry")));
            Caption = 'Posted Purch. Inv. No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; "HISOverhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50501; "HISOverhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50502; "HISAdministrationOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50503; "HISSales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50504; "HISRisk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50505; "HISInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50509; "HISTotalCostwithOverhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "HISOutline Agreement";
        }

    }
    keys
    {
        key(HISKey1; "HISOutline Agreement No.")
        {

        }

    }
}
