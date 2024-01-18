tableextension 50036 HIStableextension50036 extends "Resource Group"
{
    // #1..26
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     51           New Field Effort Type
    fields
    {
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";
        }
    }
}

