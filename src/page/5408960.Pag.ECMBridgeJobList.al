page 5408960 "HISECMBridge Job List"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-10-29  kha               created

    Caption = 'ECMBridge archive jobs';
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "ECMBridge Job";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Company; Company)
                {
                }
                field(DocumentID; DocumentID)
                {
                }
                field(Definition; Definition)
                {
                }
                field(FieldmappingNo; FieldmappingNo)
                {
                }
                field(IsRevision; IsRevision)
                {
                }
                field(Status; Status)
                {
                }
                field(Description; Description)
                {
                }
                field(DMSUID; DMSUID)
                {
                }
                field(MultipleArchiving; MultipleArchiving)
                {
                }
                field("Table Name"; "Table Name")
                {
                }
                field("Record Position"; "Record Position")
                {
                }
                field(CreationDate; CreationDate)
                {
                }
                field(CreationTime; CreationTime)
                {
                }
                field(User; User)
                {
                }
                field(ServerUrl; ServerUrl)
                {
                }
            }
        }
    }

    actions
    {
    }
}

