pageextension 50247 "HISKVSPSAZDE-Lines Subform" extends "KVSPSAZDE-Lines Subform"
{
    layout
    {
        modify(StartTime)
        {
            Visible = ShowStartEndTime;
        }
        modify(EndTime)
        {
            Visible = ShowStartEndTime;
        }
        modify(BreakTime)
        {
            Visible = ShowStartEndTime;
        }
        modify(BreakMinutes)
        {
            Visible = ShowStartEndTime;
        }
        addlast(RepeaterControl)
        {
            field("HISShortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("HISShortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(Getlastactivity) { }
    }

    var
        ShowStartEndTime: Boolean;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Line No." += xRec."Line No." + 10000;
        Rec."Job No." := xRec."Job No.";
        Rec.Description := xRec.Description;
        Rec."Work Package Code" := xRec."Work Package Code";
        Rec."Phase Code" := xRec."Phase Code";
        Rec."Task Code" := xRec."Task Code";
        Rec."Step Code" := xRec."Step Code";
        Rec."Dimension Set ID" := xRec."Dimension Set ID";
        Rec."Shortcut Dimension 1 Code" := xRec."Shortcut Dimension 1 Code";
        Rec."Shortcut Dimension 2 Code" := xRec."Shortcut Dimension 2 Code";
        Rec."To-Do No." := xRec."To-Do No.";
    end;

    local procedure SetShowStartEndTime()
    var
        JobsSetupLoc: Record "Jobs Setup";
    begin
        JobsSetupLoc.Get();
        ShowStartEndTime := JobsSetupLoc."KVSPSA ZDEWithFromToTime";
    end;
}
