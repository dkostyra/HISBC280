/*codeunit 50007 "Update Currency Ex. Rates File"
// Check, if still necessary
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS037  2019-12-10  DAKO    KVS996       New Object.
    // 002 HIS045  2020-01-17  DAKO                 Set all Exchange rates to "Fix Exchange Rate Amount"::"Relational Currency"

    Permissions = TableData "Data Exch." = rimd;
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        ImportXMLFile: File;
        DataExchDef: Record "Data Exch. Def";
        ResponseInStream: InStream;
        DataExch: Record "Data Exch.";
        SourceName: Text;
        PosPipe: Integer;
        CurrExRate: Record "Currency Exchange Rate";
    begin
        TestField("Parameter String");
        // Parameter String Part 1 = Path
        // Parameter String Part 2 = DataExchangeDef.Code

        PosPipe := StrPos("Parameter String", '|');
        if PosPipe = 0 then
            Error('Wrong Parameter String');
        FilePath := CopyStr("Parameter String", 1, PosPipe - 1);
        DataExDefCode := CopyStr("Parameter String", PosPipe + 1, StrLen(CopyStr("Parameter String", PosPipe + 1, StrLen("Parameter String"))));

        ImportXMLFile.TextMode(true);
        ImportXMLFile.Open(FilePath);
        ImportXMLFile.CreateInStream(ResponseInStream);

        DataExchDef.Get(DataExDefCode);
        DataExch.InsertRec(SourceName, ResponseInStream, DataExchDef.Code);
        CODEUNIT.Run(DataExchDef."Reading/Writing Codeunit", DataExch);
        DataExchDef.ProcessDataExchange(DataExch);
        ImportXMLFile.Close;
        //dako++
        Commit;

        CurrExRate.SetFilter("Fix Exchange Rate Amount", '<>%1', CurrExRate."Fix Exchange Rate Amount"::"Relational Currency");
        if CurrExRate.FindSet(true) then
            CurrExRate.ModifyAll("Fix Exchange Rate Amount", CurrExRate."Fix Exchange Rate Amount"::"Relational Currency");
        //dako--
    end;

    var
        FilePath: Text[80];
        DataExDefCode: Code[20];
}

*/