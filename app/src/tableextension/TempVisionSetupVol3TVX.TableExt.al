tableextension 50379 "HISTempVisionSetupVol3TVX" extends TempVisionSetupVol3TVX
{
    fields
    {
        field(50000; "HIS/DATEVConsultantNo"; Code[20])
        {
            Caption = 'HIS/DATEV Consultant No.';
            DataClassification = CustomerContent;
            Description = 'DS03';
        }
        field(50001; "HIS/DATEVCompanyNo"; Code[20])
        {
            Caption = 'HIS/DATEV Company No.';
            DataClassification = CustomerContent;
        }
        field(50010; "HIS/PubHolApproval"; Boolean)
        {
            Caption = 'HIS/Pub. Hol. Approval';
            DataClassification = CustomerContent;
        }
        field(50011; "HIS/TAClassIndividual"; Option)
        {
            Caption = 'HIS/TA Class (Individual)';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Time Account 1,Time Account 2,Time Account 3,Time Account 4,Time Account 5,Time Account 6,Time Account 7,Time Account 8,Time Account 9,Time Account 10';
            OptionMembers = " ","Time Account 1","Time Account 2","Time Account 3","Time Account 4","Time Account 5","Time Account 6","Time Account 7","Time Account 8","Time Account 9","Time Account 10";
        }
        field(50020; "HISGE/Export Agiles"; Boolean)
        {
            Caption = 'GE/Export Agiles';
            DataClassification = CustomerContent;
        }
        field(50021; "HISGE/Agiles Superior"; Boolean)
        {
            Caption = 'GE/Agiles Superior';
            DataClassification = CustomerContent;
        }
    }
}
