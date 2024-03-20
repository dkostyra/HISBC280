tableextension 50128 "HISKVSPSAJobColumnLayout" extends "KVSPSAJob Column Layout"
{
    fields
    {
        field(50000; "HISInclude in Project Control"; Boolean)
        {
            Caption = 'Include in Project Control';
            DataClassification = CustomerContent;
        }
    }

    fieldgroups
    {
        addlast(DropDown; "Column Header") { }
    }
}