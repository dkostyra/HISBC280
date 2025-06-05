codeunit 50126 HISUpdateJobAccountEntries
{
    trigger OnRun()
    var
        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;

    begin

        KVSPSAJobPSPHeader.SetRange(Active, true);
        Report.RunModal(Report::KVSPSAUpdateJobAccountEntries, false, false, KVSPSAJobPSPHeader);
    end;

}
