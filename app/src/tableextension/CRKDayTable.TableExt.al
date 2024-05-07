tableextension 50290 "HISCRK Day Table" extends "CRK Day Table"
{
    fields
    {
        field(50000; "HISLodging fix rate"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Lodging fix rate Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50001; "HISLodging fix rate taxable"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Lodging fix rate taxable Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50002; "HISLodging fix rate taxed"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Lodging fix rate taxed Freileitung';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }
}
