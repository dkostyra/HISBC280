tableextension 50158 HIStableextension50158 extends KVSPSAJobEvaluationTemplateLi
{
    // #1..18
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     71           field 5 "Source Table": new option Forecast
    //                         74           field 5 "Source Table": new options Commitment,RcvdNotInv,NotInvRess
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         1210         new field: 50610 Addition Type (Option)
    //
    //
    //
    // HIS.DAKO  2023-03-28  New Fields "Prev. Input Amount", "Prev. Evaluation Amount"
    fields
    {
        modify(SourceTable)
        {
            //Unsupported feature: Property Modification (OptionString) on ""Source Table"(Field 5)".

            Description = 'KVS Extended Option String with 4 new values';
            OptionCaption = 'G/L Entry,Job Entry,Job Account Entry,Advances,Evaluation Template,Order Amount,Evaluation Entry,Remaining Cost,AdvanceInvoice,Progress,Forecast,Commitment,Received Not Inv.,Not Inv. Resource';
        }
        field(50610; "HISAddition Type"; Option)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'Normal,Level 1,Administration,Sales,Risk,Interest,Level 2,Total With Level 2';
            OptionMembers = Normal,"Level 1",Administration,Sales,Risk,Interest,"Level 2","Total With Level 2";
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup(KVSPSAJobEvaluationTemplateHdr."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    procedure GetPrevInputAmt(): Decimal
    var
        PostedJobEvalTemplLine: Record KVSPSAPostedJobEvalTemplateLi;
    begin
        PostedJobEvalTemplLine.SetRange("Job No.", "Job No.");
        PostedJobEvalTemplLine.SetRange("Evaluation Book Code", "Evaluation Book Code");
        PostedJobEvalTemplLine.SetFilter("Posting Period", '<%1', "Posting Period");
        PostedJobEvalTemplLine.SetRange("Line No.", "Line No.");
        PostedJobEvalTemplLine.SetRange("Row No.", "Row No.");
        if PostedJobEvalTemplLine.FindLast() then
            exit(PostedJobEvalTemplLine."Input Amount")
        else
            exit(0);
    end;

    procedure GetPrevEvalAmount(): Decimal
    var
        PostedJobEvalTemplLine: Record KVSPSAPostedJobEvalTemplateLi;
    begin
        PostedJobEvalTemplLine.SetRange("Job No.", "Job No.");
        PostedJobEvalTemplLine.SetRange("Evaluation Book Code", "Evaluation Book Code");
        PostedJobEvalTemplLine.SetFilter("Posting Period", '<%1', "Posting Period");
        PostedJobEvalTemplLine.SetRange("Line No.", "Line No.");
        PostedJobEvalTemplLine.SetRange("Row No.", "Row No.");
        if PostedJobEvalTemplLine.FindLast() then
            exit(PostedJobEvalTemplLine."Evaluation Amount")
        else
            exit(0);
    end;
}
