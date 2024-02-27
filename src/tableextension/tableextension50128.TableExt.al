tableextension 50128 "HISKVSPSAJob Column Layout" extends "KVSPSAJob Column Layout"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     54           Extend Field 6 with Forecast
    //                         785          Add DropDown-FieldGroup
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 New Field 50000 "Include in Project Control"
    fields
    {
        modify("Ledger Entry Type")
        {
            //Unsupported feature: Property Modification (OptionString) on ""Ledger Entry Type"(Field 6)".

            Description = 'KVS: Extended with ForeCast';
            OptionCaption = 'Job Entries,Job Account Entries,Commitment,Time Commitment,,,,,Job Forecast Entries';
        }
        field(50000; "HISInclude in Project Control"; Boolean)
        {
            Caption = 'Include in Project Control';
            DataClassification = CustomerContent;
            Description = 'HIS.dako';
        }
    }

    //Unsupported feature: Insertion (FieldGroupCollection) on "(FieldGroup: DropDown)".
}
