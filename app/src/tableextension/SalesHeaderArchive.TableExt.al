tableextension 50083 "HISSales Header Archive" extends "Sales Header Archive"
{
    fields
    {
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
        }
    }
}
