page 50012 "Job Automatic Dimension Mappin"
{
    ApplicationArea = All;
    Caption = 'Job Automatic Dimension Mapping';
    PageType = List;
    SourceTable = "HISJob auto. Dimension Mapping";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Dimension Code"; Rec."Dimension Code") { ToolTip = ' ', Locked = true; }
                field("Shortcut Dimension"; Rec."Shortcut Dimension") { }
                field("Field No. Job"; Rec."Field No. Job") { }
                field("Field Name Job"; Rec."Field Name Job") { }
            }
        }
    }
}
