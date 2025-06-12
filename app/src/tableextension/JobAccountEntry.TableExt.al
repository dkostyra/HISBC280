tableextension 50057 HISJobAccountEntry extends "KVSPSA Job Account Entry"
{
    fields
    {
        field(50000; HISTotalCostLCYwithOH; Decimal)
        {
            Caption = 'Total Cost with Overhead (LCY)';
            DataClassification = ToBeClassified;
        }
    }
}
