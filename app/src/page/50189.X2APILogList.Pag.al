page 50189 "HISX2API Log List"
{
    ApplicationArea = All;
    Caption = 'X2API Log';
    Editable = false;
    PageType = List;
    SourceTable = "HISX2API Log";
    UsageCategory = None;
    DeleteAllowed = true;
    InsertAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Connection Code"; Rec."Connection Code")
                {
                    ApplicationArea = All;
                }
                field("Timestamp"; Rec."HISTimestamp")
                {
                    ApplicationArea = All;
                }
                field(Direction; Rec.Direction)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyle;
                }
                field("Records Processed"; Rec."Records Processed")
                {
                    ApplicationArea = All;
                }
                field("Fields Changed"; Rec."Fields Changed")
                {
                    ApplicationArea = All;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = All;
                }
                field("Triggered By"; Rec."Triggered By")
                {
                    ApplicationArea = All;
                }
                field("Source Mapping No."; Rec."Source Mapping No.")
                {
                    ApplicationArea = All;
                }
                field("Target Mapping No."; Rec."Target Mapping No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowPayload)
            {
                ApplicationArea = All;
                Caption = 'JSON Payload anzeigen';
                Image = ExportFile;
                ToolTip = 'Shows the JSON payload stored for this log entry.';

                trigger OnAction()
                var
                    PayloadText: Text;
                begin
                    PayloadText := Rec.GetPayload();
                    if PayloadText = '' then
                        Message(NoPayloadMsg)
                    else
                        Message(PayloadText);
                end;
            }
        }
    }

    var
        StatusStyle: Text;
        NoPayloadMsg: Label 'Für diesen Eintrag wurde kein Payload gespeichert.';

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Success:
                StatusStyle := 'Favorable';
            Rec.Status::Error:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
