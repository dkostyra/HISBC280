table 53700 "HISX2API Connection"
{
    Caption = 'X2API Connection';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISX2API Connection List";
    LookupPageId = "HISX2API Connection List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(10; "Base URL"; Text[250])
        {
            Caption = 'Base URL';
            ToolTip = 'Full base URL of the target system endpoint, e.g. https://api.example.com/bc/v2.0/. Leave empty for same-instance company-to-company transfers.';
        }
        field(11; "Auth Type"; Option)
        {
            Caption = 'Auth Type';
            OptionCaption = 'None,Bearer Token,Basic Auth';
            OptionMembers = None,"Bearer Token","Basic Auth";
            ToolTip = 'Authentication method used when calling the target URL. Credentials are stored in Isolated Storage, not in this table.';
        }
        field(12; "Secret Name"; Text[100])
        {
            Caption = 'Secret Name';
            ToolTip = 'Key name under which the token or password is stored in Isolated Storage. The value is never stored in the database.';
        }
        field(20; "Source Mapping No."; Integer)
        {
            Caption = 'Source Mapping No.';
            TableRelation = "HISExcel Mapping Header"."Nr." where("HISAPI Enabled" = const(true));
            ToolTip = 'Mapping used to read data from the source (export side). Must have API Enabled = true.';
        }
        field(21; "Source Mapping Description"; Text[50])
        {
            CalcFormula = lookup("HISExcel Mapping Header".Description where("Nr." = field("Source Mapping No.")));
            Caption = 'Source Mapping';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Target Mapping No."; Integer)
        {
            Caption = 'Target Mapping No.';
            TableRelation = "HISExcel Mapping Header"."Nr." where("HISAPI Enabled" = const(true));
            ToolTip = 'Mapping used to write data to the target (import side). Must have API Enabled = true. Can be the same as Source Mapping No.';
        }
        field(23; "Target Mapping Description"; Text[50])
        {
            CalcFormula = lookup("HISExcel Mapping Header".Description where("Nr." = field("Target Mapping No.")));
            Caption = 'Target Mapping';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "Target Company"; Text[50])
        {
            Caption = 'Target Company';
            TableRelation = Company.Name;
            ToolTip = 'Target company name for same-instance company-to-company transfers. Leave empty when Base URL is set (external system).';
        }
        field(40; "Last Sync At"; DateTime)
        {
            Caption = 'Last Sync At';
            Editable = false;
        }
        field(41; "Last Sync Status"; Option)
        {
            Caption = 'Last Sync Status';
            Editable = false;
            OptionCaption = ' ,Success,Error';
            OptionMembers = " ",Success,Error;
        }
        field(42; "Last Sync Message"; Text[250])
        {
            Caption = 'Last Sync Message';
            Editable = false;
        }
        field(50; Enabled; Boolean)
        {
            Caption = 'Enabled';
            InitValue = true;
            ToolTip = 'When disabled, this connection is skipped by the job queue runner but can still be triggered manually.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        LogEntry: Record "HISX2API Log";
    begin
        LogEntry.SetRange("Connection Code", "Code");
        LogEntry.DeleteAll();
    end;
}
