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
        field(50001; "HISMasterDocLayoutVariant"; Enum HISMasterDocLayoutVariant)
        {
            Caption = 'MasterDoc Layout Variant', Comment = 'Masterbeleg Layout Variante';
            DataClassification = CustomerContent;
        }
        field(50002; "HISMasterDocFooterVariant"; Enum HISMasterDocFooterVariant)
        {
            Caption = 'MasterDoc Footer Variant', Comment = 'Masterbeleg Footer Variante';
            DataClassification = CustomerContent;
        }
        field(50003; "HISMasterDocLogoPaddingLeft"; Decimal)
        {
            Caption = 'MasterDoc Logo Padding Left (mm)', Comment = 'Masterbeleg Logo Rand links (mm)';
            MinValue = 0;
            MaxValue = 60;
            DataClassification = CustomerContent;
        }
    }
}
