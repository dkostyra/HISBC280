#pragma implicitwith disable
page 50091 "HISAudit Type Sequence  Sub"
{
    Caption = 'Audit Sequences';
    PageType = ListPart;
    SourceTable = "HISAudit Sequence Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; Rec."Starting Date") { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Audit Period"; Rec."Audit Period") { }
                field("Audit Reference"; Rec."Audit Reference") { }
                field("Reference Name"; Rec."Reference Name") { }
                field("Min. Net Amount"; Rec."Min. Net Amount") { }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

