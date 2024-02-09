tableextension 50228 HIStableextension50228 extends KVSKBAComRate //CommissionRate
{
    // #1..20
    // 
    // HIS.DAKO  2023-05-05  New Field "Job Commission" (bool)
    fields
    {
        field(50000; "HISJob Commission"; Boolean)
        {
            Caption = 'Job Commission';
            DataClassification = ToBeClassified;
        }
    }
}

