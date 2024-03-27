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
        addafter(Getlastactivity)
        {

        }
    }

    var
        ShowStartEndTime: Boolean;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Line No." += xRec."Line No." + 10000;
        Rec."Job No." := xRec."Job No.";
        Rec.Description := xRec.Description;
        Rec."Work Package Code" := xRec."Work Package Code";
        rec."Phase Code" := xrec."Phase Code";
        rec."Task Code" := xrec."Task Code";
        rec."Step Code" := xrec."Step Code";
        rec."Dimension Set ID" := xrec."Dimension Set ID";
        rec."Shortcut Dimension 1 Code" := xRec."Shortcut Dimension 1 Code";
        rec."Shortcut Dimension 2 Code" := xrec."Shortcut Dimension 2 Code";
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

