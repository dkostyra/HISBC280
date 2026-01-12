table 72612 HISErrorLogForecastBatch
{
    Caption = 'Error Log Forecast Batch';
    DataClassification = CustomerContent;
    LookupPageId = HISErrorLogForecastBatch;
    DrillDownPageId = HISErrorLogForecastBatch;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            Editable = false;
            ToolTip = 'Specifies the unique number of the record.';
        }
        field(11; "Last Error Code"; Text[2048])
        {
            Caption = 'Last Error Code';
            Editable = false;
            ToolTip = ' ', Locked = true;
        }
        field(12; "Last Error Text"; Text[2048])
        {
            Caption = 'Last Error Text';
            Editable = false;
            ToolTip = ' ', Locked = true;
        }
        field(13; "Last Error Stack"; Text[2048])
        {
            Caption = 'Last Error Stack';
            Editable = false;
            ToolTip = ' ', Locked = true;
        }

        field(14; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
            ToolTip = ' ', Locked = true;
            TableRelation = Job."No.";
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(JobNo; "Job No.")
        {
        }
    }
}
