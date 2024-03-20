tableextension 50134 "HISKVSPSAJobPSPLineTemplate" extends "KVSPSA Job PSP Line Template"
{
    fields
    {
        field(50005; "HISPrint Order No. Addition"; Boolean)
        {
            Caption = 'Print Order No. Addition';
            DataClassification = CustomerContent;
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
        }
        field(50025; "HISSub-Project Manager"; Code[20])
        {
            Caption = 'Sub-Project Manager';
            DataClassification = CustomerContent;
            TableRelation = Resource;
        }
        field(50800; HISOutlineAgreementPerform; Boolean)
        {
            Caption = 'Outline Agreement Performance';
            DataClassification = CustomerContent;
        }
    }
}
