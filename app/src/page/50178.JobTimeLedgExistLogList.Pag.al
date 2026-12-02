// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-24  RLe                 new Object - Debugging: log which
//                                 "Job Jnl.-Post Line" event was
//                                 raised for a job journal line that
//                                 has a related Job Time Ledger Entry.

page 50178 HISJobTimeLedgExistLogList
{
    ApplicationArea = All;
    Caption = 'Job Time Ledger Existence Log';
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = HISJobTimeLedgExistLog;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.") { ToolTip = 'Specifies the entry number of the log entry.'; }
                field("Event Name"; Rec."Event Name") { ToolTip = 'Specifies which event of Job Jnl.-Post Line was raised.'; }
                field("Logged At"; Rec."Logged At") { ToolTip = 'Specifies the date and time the event was raised.'; }
                field("Job No."; Rec."Job No.") { ToolTip = 'Specifies the related job number.'; }
                field("Journal Template Name"; Rec."Journal Template Name") { ToolTip = 'Specifies the journal template name of the job journal line.'; }
                field("Journal Batch Name"; Rec."Journal Batch Name") { ToolTip = 'Specifies the journal batch name of the job journal line.'; }
                field("Line No."; Rec."Line No.") { ToolTip = 'Specifies the line number of the job journal line.'; }
                field("Time Ledger Entry No."; Rec."Time Ledger Entry No.") { ToolTip = 'Specifies the related Job Time Ledger Entry No.'; }
                field("Job Time Ledger Entry Exists"; Rec."Job Time Ledger Entry Exists") { ToolTip = 'Specifies whether the Job Time Ledger Entry still existed at the time the event was raised.'; }
            }
        }
    }
}
