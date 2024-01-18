table 5408922 "HISECMBridge Linked Doc"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // KVS/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2014-10-31  HAG/kh              new Field FilePath for Attachments located in FileSystem
    // 002       2017-03-21  KVS/kh              Print, Archive, BeforePrimaryDocument, Remove added
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBRIDGE
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-12-17  kha               new blob-field "Content"

    Caption = 'ECMBridge Linked Doc';
    DataPerCompany = false;

    fields
    {
        field(1; JobNo; Integer)
        {
            Caption = 'Job No.';
            TableRelation = "ECMBridge Job";
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'DMS,FILE';
            OptionMembers = DMS,FILE;
        }
        field(11; ID; Text[250])
        {
            Caption = 'ID';
        }
        field(12; FilePath; Text[250])
        {
            Caption = 'Filepath';
        }
        field(100; Print; Boolean)
        {
            Caption = 'print';
            InitValue = true;
        }
        field(101; Archive; Boolean)
        {
            Caption = 'archive';
            InitValue = true;
        }
        field(102; BeforePrimaryDocument; Boolean)
        {
            Caption = 'sort in front of primary document';
            InitValue = false;
        }
        field(103; Remove; Boolean)
        {
            Caption = 'remove file';
            InitValue = false;
        }
        field(200; Content; BLOB)
        {
            Caption = 'content';
            Description = 'ecm001';
        }
    }

    keys
    {
        key(Key1; JobNo, LineNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

