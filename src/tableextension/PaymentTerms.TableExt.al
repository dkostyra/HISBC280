tableextension 71150 HISPaymentTerms extends "Payment Terms"
{
    fields
    {
        field(71150; "Due Date Calc. (Purch.)"; Option)
        {
            OptionMembers = "Document Date","Posting Date","Receipt Date";
            Caption = 'Due Date Calc. (Purch.)';
            DataClassification = ToBeClassified;
        }
    }
}
