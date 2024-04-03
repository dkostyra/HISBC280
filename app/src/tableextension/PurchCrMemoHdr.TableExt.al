tableextension 50033 "HISPurch.Cr.Memo Hdr." extends "Purch. Cr. Memo Hdr."
{
    fields
    {
        field(50010; "HISaWF - Project No."; Code[20])
        {
            Caption = 'aWF - Project No.';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = Job;
        }
        field(50011; "HISaWF - Responsibility Center"; Code[10])
        {
            Caption = 'aWF - Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = "Responsibility Center";
        }
        field(50012; "HISaWF Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'aWF Amount';
            DataClassification = CustomerContent;
            Description = 'HIS060';
            Editable = false;
        }
        field(50013; "HISaWF Status Code"; Integer)
        {
            Caption = 'aWF Status Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50014; "HISaWF Status Name"; Text[30])
        {
            Caption = 'aWF Status Name';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50015; "HISaWF Work Package Code"; Code[20])
        {
            Caption = 'aWF Work Package Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50016; "HISaWF Part Project Leader"; Code[20])
        {
            Caption = 'aWF Part Project Leader';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50017; "HISaWF Archive"; Boolean)
        {
            Caption = 'aWF Archive';
            DataClassification = CustomerContent;
            Description = 'HIS196';
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = CustomerContent;
            Description = 'HIS058';
            Editable = false;
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = CustomerContent;
            Description = 'HIS058';
            Editable = false;
        }
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
        }
        field(95002; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = CustomerContent;
        }
    }
    keys
    {
        key(HISKey1; "HISDocument Archived")
        {
            // TODO : Check with Next Version
        }
    }
}
