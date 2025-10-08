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
        field(50001; HISMasterDocLayoutVariant; Enum HISMasterDocLayoutVariant)
        {
            Caption = 'MasterDoc Layout Variant', Comment = 'Masterbeleg Layout Variante';
            DataClassification = CustomerContent;
        }
        field(50002; HISMasterDocFooterVariant; Enum HISMasterDocFooterVariant)
        {
            Caption = 'MasterDoc Footer Variant', Comment = 'Masterbeleg Footer Variante';
            DataClassification = CustomerContent;
        }
        field(50003; HISMasterDocLogoPaddingLeft; Decimal)
        {
            Caption = 'MasterDoc Logo Padding Left (mm)', Comment = 'Masterbeleg Logo Rand links (mm)';
            MinValue = 0;
            MaxValue = 60;
            DataClassification = CustomerContent;
        }
        field(50004; HISPurchOrderFooterExtTextCode; Code[20])
        {
            Caption = 'Purchase Order Footer Ext. Text Code', Comment = 'Textbaustein Fusstext EK Bestellung';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text".Code;
        }
        field(50005; HISEnableAdvEntriesOnInv; Boolean)
        {
            Caption = 'Enable Advance Entries on Adv. Invoice', Comment = 'Anzahlungsposten auf AZ Rechnungen aktivieren';
            DataClassification = CustomerContent;
        }
        field(50006; HISHideCompanyAddress; Boolean)
        {
            Caption = 'Hide Company Address on Doc. Header', Comment = 'Firmenadresse im Belegkopf nicht anzeigen';
            DataClassification = CustomerContent;
        }
        field(50007; HISHideVATInfoInDocLines; Boolean)
        {
            Caption = 'Hide VAT Info in Document Lines', Comment = 'MwSt.-Satz in Belegzeilen nicht anzeigen';
            DataClassification = CustomerContent;
        }
        field(50008; HISPurchOrderHeaderExtTextCode; Code[20])
        {
            Caption = 'Purchase Order Header Ext. Text Code', Comment = 'Textbaustein Kopftext EK Bestellung';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text".Code;
        }
        field(50009; HISPrintAddAddrBeforeDocLine; Boolean)
        {
            Caption = 'Print additional adresses before document lines', Comment = 'Zusatzadressen vor den Belegzeilen drucken';
            DataClassification = CustomerContent;
        }
        field(50010; "HISHouse Number"; Text[10])
        {
            Caption = 'House Number';
            DataClassification = CustomerContent;
        }
        field(50011; "HISFloor Number"; Text[10])
        {
            Caption = 'Floor Number';
            DataClassification = CustomerContent;
        }
        field(50012; "HISRoom Number"; Text[10])
        {
            Caption = 'Room Number';
            DataClassification = CustomerContent;
        }
        field(50013; "HISIC-Partnercode"; Code[20])
        {
            Caption = 'IC-Partnercode';
            DataClassification = CustomerContent;
        }
        field(50015; "HISWarning Message Text"; Text[150])
        {
            Caption = 'Warning Message Text';
            DataClassification = CustomerContent;
        }
        field(50016; HISWarningMessageActive; Boolean)
        {
            Caption = 'Warning Message active';
            DataClassification = CustomerContent;
        }

    }
}
