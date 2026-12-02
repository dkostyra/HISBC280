// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-24  RLe                 new Object - Debugging: log which
//                                 "Job Jnl.-Post Line" event was
//                                 raised for a job journal line that
//                                 has a related Job Time Ledger Entry.

enum 69485 HISJobTimeLedgLogEvent
{
    Caption = 'Job Time Ledger Log Event';
    Extensible = false;

    value(0; OnBeforeCode) { Caption = 'OnBeforeCode'; }
    value(1; OnBeforeCreateJobRegister) { Caption = 'OnBeforeCreateJobRegister'; }
    value(2; OnCreateJobLedgEntryOnBeforeAssignQtyCostPrice) { Caption = 'OnCreateJobLedgEntryOnBeforeAssignQtyCostPrice'; }
    value(3; OnCreateJobLedgerEntryOnAfterAssignLedgerEntryTypeAndNo) { Caption = 'OnCreateJobLedgerEntryOnAfterAssignLedgerEntryTypeAndNo'; }
    value(4; OnBeforeJobLedgEntryInsert) { Caption = 'OnBeforeJobLedgEntryInsert'; }
    value(5; OnBeforeApplyUsageLink) { Caption = 'OnBeforeApplyUsageLink'; }
    value(6; OnAfterApplyUsageLink) { Caption = 'OnAfterApplyUsageLink'; }
    value(7; OnAfterRunCode) { Caption = 'OnAfterRunCode'; }
}
