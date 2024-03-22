tableextension 50277 "HISCRKSetup" extends "CRK Setup"
{
    fields
    {
        field(50000; "HISDaily Total"; Decimal)
        {
            Caption = 'Daily Total (Arrival / departure days)';
            DataClassification = CustomerContent;
        }
        field(50001; "HISVoucherTypeLodging fix rate"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate (Arrival / departure days)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
        field(50002; "HISVoucherType Lodging taxable"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate taxable Freileit (Arrival / departure days)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
        field(50003; "HISVoucher Type Lodging taxed"; Code[20])
        {
            Caption = 'Voucher Type Lodging flat taxed Freileit (Arrival / departure days)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
        field(50004; "HISTravel-Type Freileitung"; Code[20])
        {
            Caption = 'Travel-Type Freileitung';
            DataClassification = CustomerContent;
            TableRelation = "CRK Travel Type";
        }
        field(50005; "HISDaily Total 2"; Decimal)
        {
            Caption = 'Daily Total (during the travel)';
            DataClassification = CustomerContent;
        }
        field(50006; "HISVouchTypeLodging fix rate 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate (during the travel)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
        field(50007; "HISVoucherTypeLodgingtaxable 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate taxable Freileit (during the travel)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
        field(50008; "HISVoucherType Lodging taxed 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging flat taxed Freileit (during the travel)';
            DataClassification = CustomerContent;
            TableRelation = "CRK Voucher Type";
        }
    }
}