pageextension 50619 "HISaWFToDoTemplateCard" extends "aWF - To-do Template Card"
{
    layout
    {
        addlast(Allgemein)
        {
            field("HISE-Mail Subject"; Rec."HISE-Mail Subject")
            {
                ApplicationArea = All;
                ToolTip = 'The following placeholders can be used in the email subject: %1 = Workflow Code, %2 = Document Type, %3 = Document No.';
                trigger OnAssistEdit()
                var
                    PlaceHolderHintMsg: Label 'The following placeholders can be used in the email subject:\%1 = Workflow Code\%2 = Document Type\%3 = Document No.';
                begin
                    Message(PlaceHolderHintMsg);
                end;
            }
        }
        addafter("Condition Description")
        {
            field(HISShowInNotes1; Rec."HISShow in Notes")
            {
                ApplicationArea = All;
            }
            group("HISManual Completion")
            {
                Caption = 'Manual Completion';
                Visible = Rec.Type = Rec.Type::"Manual Completion";
                field(HISShowInNotes2; Rec."HISShow in Notes")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

