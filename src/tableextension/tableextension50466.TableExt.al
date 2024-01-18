tableextension 50466 HIStableextension50466 extends "ES Trace Client"
{
    Caption = 'Trace Client';
    fields
    {
        modify("Recording Code")
        {
            Caption = 'Recording Code';
        }
        modify(SPID)
        {
            Caption = 'SPID';
        }
        modify("Company Name")
        {
            Caption = 'Company Name';
        }
        modify(LoginName)
        {
            Caption = 'LoginName';
        }
        modify(ApplicationName)
        {
            Caption = 'ApplicationName';
        }
        modify(ClientProcessID)
        {
            Caption = 'ClientProcessID';
        }
        modify("Include in Rec. Permissions")
        {
            Caption = 'Include in Rec. Permissions';
        }
        modify("Trace Events")
        {
            Caption = 'Trace Events';
        }
        modify(HostName)
        {
            Caption = 'HostName';
        }
        modify(DatabaseName)
        {
            Caption = 'DatabaseName';
        }
        modify("Object Trace Events")
        {
            Caption = 'Object Trace Events';
        }
        modify("TableData Trace Events")
        {
            Caption = 'TableData Trace Events';
        }
        modify(Reads)
        {
            Caption = 'Reads';
        }
        modify(Writes)
        {
            Caption = 'Writes';
        }
        modify(Duration)
        {
            Caption = 'Duration';
        }
        modify(RowCounts)
        {
            Caption = 'RowCounts';
        }
        modify("Object Type Filter")
        {
            Caption = 'Object Type Filter';
            OptionCaption = 'TableData,Table,Form,Report,Dataport,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
    }
}

