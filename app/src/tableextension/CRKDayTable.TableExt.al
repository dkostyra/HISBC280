tableextension 50290 "HISCRK Day Table" extends "CRK Day Table"
{
    fields
    {
        field(50000; "HISLodging fix rate"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
            AutoFormatType = 1;
        }
        field(50001; "HISLodging fix rate taxable"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate taxable Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
            AutoFormatType = 1;
        }
        field(50002; "HISLodging fix rate taxed"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lodging fix rate taxed Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
            AutoFormatType = 1;
        }
    }
}
