page 5408936 "HISECMBridge Linked Doc"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...

    Caption = 'ECMBridge linked documents';
    PageType = List;
    SourceTable = "ECMBridge Linked Doc";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(JobNo; JobNo)
                {
                }
                field(LineNo; LineNo)
                {
                }
                field(Type; Type)
                {
                }
                field(ID; ID)
                {
                }
            }
        }
    }

    actions
    {
    }
}

