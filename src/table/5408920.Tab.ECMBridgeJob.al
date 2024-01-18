table 5408920 "HISECMBridge Job"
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
    // 001       2015-05-08  HAG/kh              CreationDate, CreationTime and User added
    // 002       2015-11-18  HAG/kh              Business Paper Code added
    //                                           ServerUrl added
    // 003       2017-03-21  KVS/kh              SendFax and FaxNo added

    Caption = 'ECMBridge Job';
    DataPerCompany = false;

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'No.';
            Editable = false;
        }
        field(2; Company; Text[250])
        {
            Caption = 'Company';
            TableRelation = Company;
        }
        field(3; DocumentID; Text[40])
        {
            Caption = 'Document ID';
        }
        field(10; Definition; Text[250])
        {
            Caption = 'Definition';
            TableRelation = "ECMBridge Schema";
        }
        field(11; FieldmappingNo; Integer)
        {
            Caption = 'Fieldmapping No.';
            TableRelation = "Fieldmapping Header";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(12; IsRevision; Boolean)
        {
            Caption = 'Revision';
        }
        field(20; Status; Option)
        {
            Caption = 'State';
            OptionCaption = 'Created,Master archived,Merging,Archived,Completed';
            OptionMembers = Created,"Master archived",Merging,Archived,Completed;
        }
        field(21; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(22; DMSUID; Text[250])
        {
            Caption = 'DMS UID';
        }
        field(23; MultipleArchiving; Boolean)
        {
            Caption = 'Multiple Archiving';
        }
        field(24; "Table Name"; Text[250])
        {
            Caption = 'Tablename';
        }
        field(25; "Record Position"; Text[250])
        {
            Caption = 'Record Position';
        }
        field(26; PrintPath; Text[250])
        {
            Caption = 'Printpath PDF';
        }
        field(27; PrintAsPDF; Boolean)
        {
            Caption = 'Print as PDF';
        }
        field(28; "Add Business Paper"; Boolean)
        {
            Caption = 'Add Business Paper';
        }
        field(30; CreationDate; Date)
        {
            Caption = 'Creation Date';
        }
        field(31; CreationTime; Time)
        {
            Caption = 'Creation Time';
        }
        field(32; User; Text[50])
        {
            Caption = 'User';
        }
        field(33; "Business Paper Code"; Text[30])
        {
        }
        field(34; ServerUrl; Text[250])
        {
        }
        field(100; SendFax; Boolean)
        {
            Caption = 'send Fax';
            InitValue = false;
        }
        field(101; FaxNo; Text[80])
        {
            Caption = 'Fax No.';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; DocumentID)
        {
        }
    }

    fieldgroups
    {
    }
}

