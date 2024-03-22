tableextension 50158 "HISPSAJobEvaluationTemplateLi" extends KVSPSAJobEvaluationTemplateLi
{
    fields
    {
        field(50610; "HISAddition Type"; enum HISAdditionType)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
        }
    }

    internal procedure GetPrevInputAmt(): Decimal
    var
        KVSPSAPostedJobEvalTemplateLi: Record KVSPSAPostedJobEvalTemplateLi;
    begin
        if FindLastInputLine(KVSPSAPostedJobEvalTemplateLi) then
            exit(KVSPSAPostedJobEvalTemplateLi."Input Amount");
        exit(0);
    end;

    internal procedure GetPrevEvalAmount(): Decimal
    var
        KVSPSAPostedJobEvalTemplateLi: Record KVSPSAPostedJobEvalTemplateLi;
    begin
        if FindLastInputLine(KVSPSAPostedJobEvalTemplateLi) then
            exit(KVSPSAPostedJobEvalTemplateLi."Evaluation Amount");
        exit(0);
    end;

    local procedure FindLastInputLine(var KVSPSAPostedJobEvalTemplateLi: Record KVSPSAPostedJobEvalTemplateLi): Boolean
    begin
        KVSPSAPostedJobEvalTemplateLi.SetRange("Job No.", Rec."Job No.");
        KVSPSAPostedJobEvalTemplateLi.SetRange("Evaluation Book Code", Rec."Evaluation Book Code");
        KVSPSAPostedJobEvalTemplateLi.SetFilter("Posting Period", '<%1', Rec."Posting Period");
        KVSPSAPostedJobEvalTemplateLi.SetRange("Line No.", Rec."Line No.");
        KVSPSAPostedJobEvalTemplateLi.SetRange("Row No.", Rec."Row No.");
        exit(KVSPSAPostedJobEvalTemplateLi.FindLast());
    end;
}
