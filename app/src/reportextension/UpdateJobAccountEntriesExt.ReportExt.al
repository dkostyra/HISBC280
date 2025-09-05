reportextension 50013 HISUpdateJobAccountEntriesExt extends KVSPSAUpdateJobAccountEntries
{
    trigger OnPreReport()
    begin
        CurrReport.ShowOutput(false);
    end;

}
