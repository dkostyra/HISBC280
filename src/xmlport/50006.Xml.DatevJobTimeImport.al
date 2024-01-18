xmlport 50006 "HISDatev Job Time Import"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS101  2020-07-29  DAKO    HWS1112      New Object.

    Direction = Import;
    FieldDelimiter = 'none';
    FieldSeparator = ';';
    Format = VariableText;
    UseRequestPage = false;

    schema
    {
        textelement(Root)
        {
            tableelement("Job-Time Journal Line"; "KVSPSAJobTimeJournalLine")
            {
                XmlName = 'JobTimeJnlLine';
                textelement(tResource)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        "Job-Time Journal Line".Validate("Resource No.", tResource);
                    end;
                }
                textelement(tPostingDate)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        Evaluate("Job-Time Journal Line"."Posting Date", tPostingDate);
                        "Job-Time Journal Line".Validate("Posting Date");
                    end;
                }
                textelement(tWorkPackage)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        "Job-Time Journal Line".Validate("Work Package Code", MapWorkPackage(tWorkPackage));
                    end;
                }
                textelement(tDim1)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        if tDim1 <> '' then
                            "Job-Time Journal Line".Validate("Shortcut Dimension 1 Code", tDim1);
                    end;
                }
                textelement(tDim2)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        "Job-Time Journal Line".Validate("Shortcut Dimension 2 Code", tDim2);
                    end;
                }
                textelement(tJobNo)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        "Job-Time Journal Line".Validate("Job No.", tJobNo);
                        if tDim1 <> '' then
                            "Job-Time Journal Line".Validate("Shortcut Dimension 1 Code", tDim1);
                    end;
                }
                textelement(tQty)
                {

                    trigger OnAfterAssignVariable()
                    begin
                        Evaluate("Job-Time Journal Line".Quantity, tQty);
                        "Job-Time Journal Line".Validate(Quantity);
                    end;
                }
                textelement(tAmt)
                {
                }

                trigger OnAfterInitRecord()
                begin
                    i := i + 1;
                    if i <= 5 then
                        currXMLport.Skip;
                end;

                trigger OnBeforeInsertRecord()
                begin
                    "Job-Time Journal Line"."Journal Template Name" := TemplateName;
                    "Job-Time Journal Line"."Journal Batch Name" := BatchName;
                    "Job-Time Journal Line"."Line No." := iNextLineNo;
                    iNextLineNo += 10000;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        Message(SuccessNoOfLinesImportedMsg, i);
    end;

    trigger OnPreXmlPort()
    begin
        rJobTimeJnlLine.SetRange("Journal Template Name", TemplateName);
        rJobTimeJnlLine.SetRange("Journal Batch Name", BatchName);
        if rJobTimeJnlLine.FindLast then
            iNextLineNo := rJobTimeJnlLine."Line No." + 10000
        else
            iNextLineNo := 10000;
    end;

    var
        rJobTimeJnlLine: Record "KVSPSAJobTimeJournalLine";
        iNextLineNo: Integer;
        TemplateName: Code[20];
        BatchName: Code[20];
        i: Integer;
        SuccessNoOfLinesImportedMsg: Label '%1 Lines imported.';

    local procedure MapWorkPackage(Code2Map: Code[20]): Code[20]
    var
        AssAttrib: Record "Assigned Attribute";
    begin
        AssAttrib.SetRange("Table No.", DATABASE::"KVSPSAWork Package");
        AssAttrib.SetRange(Code, Code2Map);
        if AssAttrib.FindFirst then
            exit(AssAttrib.Reference);
        exit(Code2Map);
    end;

    procedure SetJournal(pTemplateName: Code[20]; pBatchName: Code[20])
    begin
        TemplateName := pTemplateName;
        BatchName := pBatchName;
    end;
}

