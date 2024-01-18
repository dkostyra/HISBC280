page 5408939 "HISECMBridge Filter"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-05-20  HAG/kh              Create page ...

    Caption = 'ECMBridge Document Filter';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "ECMBridge Filter";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field(Name; Name)
                {
                }
                field(Description; Description)
                {
                }
            }
            group(Zuordnung)
            {
                Visible = false;
                field(ContextId; ContextId)
                {
                    Visible = false;
                }
                field(User; User)
                {
                    Editable = false;
                }
            }
            part("Filter Items"; "ECMBridge Filter Subform")
            {
                Caption = 'Filter Items';
                SubPageLink = "Entry No." = FIELD ("Entry No.");
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        FilterHead.Reset;
        if FilterHead.FindLast then
            "Entry No." := FilterHead."Entry No." + 1
        else
            "Entry No." := 1;

        User := UserId;
    end;

    var
        FilterHead: Record "ECMBridge Filter";
}

