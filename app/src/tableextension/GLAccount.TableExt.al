tableextension 50004 HISGLAccount extends "G/L Account"
{
    fields
    {
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
        }
    }
}