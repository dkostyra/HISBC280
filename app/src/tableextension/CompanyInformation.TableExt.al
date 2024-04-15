tableextension 50017 "HISCompany Information" extends "Company Information"
{
    fields
    {
        field(50000; "HISCertificate Picture"; Blob)
        {
            Caption = 'Certificate Picture';
            DataClassification = CustomerContent;
            Subtype = Bitmap;
        }
    }


}
