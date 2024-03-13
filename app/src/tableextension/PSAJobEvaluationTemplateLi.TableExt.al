tableextension 50158 "HISPSAJobEvaluationTemplateLi" extends KVSPSAJobEvaluationTemplateLi
{
    fields
    {
        field(50610; "HISAddition Type"; Option)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'Normal,Level 1,Administration,Sales,Risk,Interest,Level 2,Total With Level 2';
            OptionMembers = Normal,"Level 1",Administration,Sales,Risk,Interest,"Level 2","Total With Level 2";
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
