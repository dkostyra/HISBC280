tableextension 50129 "HISKVSPSAJobAccSchedule Line" extends "KVSPSAJob Acc. Schedule Line"
{
    // #1..15
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     54           New Field Addition Type
    //                                      Make Caption unique
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 New Field 50000 Include in Project Control
    Caption = 'Job Acc. Schedule Line';
    fields
    {
        field(50000; "HISInclude in Project Control"; Boolean)
        {
            Caption = 'Include in Project Control';
            DataClassification = CustomerContent;
            Description = 'HIS.dako';
        }
        field(50610; "HISAddition Type"; Option)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'Normal,Level 1,Administration,Sales,Risk,Interest,Level 2,Total With Level 2';
            OptionMembers = Normal,"Level 1",Administration,Sales,Risk,Interest,"Level 2","Total With Level 2";
        }
    }
}
