tableextension 50142 HISKVSPSAHRCockpitSetup extends "KVSPSAHR Cockpit Setup"
{
    fields
    {
        field(50000; HISUseNofromEmployeeVendor; Boolean)
        {
            Caption = 'Use No. from Employee for Vendor';
            DataClassification = CustomerContent;
        }
        field(50001; "HISUse No. from Employee/Res."; Boolean)
        {
            Caption = 'Use No. from Employee for Resource';
            DataClassification = CustomerContent;
        }
        field(50610; HISDefaultEffortTypeCode; Code[20])
        {
            Caption = 'Default Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
        }
    }
}
