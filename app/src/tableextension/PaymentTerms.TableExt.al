tableextension 50041 HISPaymentTerms extends "Payment Terms"
{
    fields
    {
        field(71150; "HISDue Date Calc. (Purch.)"; Option)
        {
            Caption = 'Due Date Calc. (Purch.)';
            DataClassification = CustomerContent;
            OptionMembers = "Document Date","Posting Date","Receipt Date";
        }
    }
}
