// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-07-30  AnMa    200192065  BCQS2 Fehler Projektbewertungen

pageextension 50212 HISKVSPSAJobEvalTemplateList extends "KVSPSAJob Eval. Template List"
{

    layout
    {

        addafter(JobNo)
        {
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addlast(RepeaterControl)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center") { ApplicationArea = All; }
            field("HISValue 1"; Rec."HISValue 1") { ApplicationArea = All; }
            field("HISValue 2"; Rec."HISValue 2") { ApplicationArea = All; }
            field("HISValue 3"; Rec."HISValue 3") { ApplicationArea = All; }
            field("HISValue 4"; Rec."HISValue 4") { ApplicationArea = All; }
            field("HISValue 5"; Rec."HISValue 5") { ApplicationArea = All; }
            field("HISValue 6"; Rec."HISValue 6") { ApplicationArea = All; }
            field("HISValue 7"; Rec."HISValue 7") { ApplicationArea = All; }
            field("HISValue 8"; Rec."HISValue 8") { ApplicationArea = All; }
            field("HISValue 9"; Rec."HISValue 9") { ApplicationArea = All; }
            field("HISValue 10"; Rec."HISValue 10") { ApplicationArea = All; }
            field(ColumnValuesDisplayed11; ColumnValuesDisplayed[1, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 1];
            }
            field(ColumnValuesDisplayed21; ColumnValuesDisplayed[2, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 1];
            }
            field(ColumnValuesDisplayed31; ColumnValuesDisplayed[3, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 1];
            }
            field(ColumnValuesDisplayed41; ColumnValuesDisplayed[4, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 1];
            }
            field(ColumnValuesDisplayed51; ColumnValuesDisplayed[5, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 1];
            }
            field(ColumnValuesDisplayed61; ColumnValuesDisplayed[6, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 1];
            }
            field(ColumnValuesDisplayed71; ColumnValuesDisplayed[7, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 1];
            }
            field(ColumnValuesDisplayed81; ColumnValuesDisplayed[8, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 1];
            }
            field(ColumnValuesDisplayed91; ColumnValuesDisplayed[9, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 1];
            }
            field("ColumnValuesDisplayed[10,1]"; ColumnValuesDisplayed[10, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 1];
            }
            field(ColumnValuesDisplayed12; ColumnValuesDisplayed[1, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 2];
            }
            field(ColumnValuesDisplayed22; ColumnValuesDisplayed[2, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 2];
            }
            field(ColumnValuesDisplayed32; ColumnValuesDisplayed[3, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 2];
            }
            field(ColumnValuesDisplayed42; ColumnValuesDisplayed[4, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 2];
            }
            field(ColumnValuesDisplayed52; ColumnValuesDisplayed[5, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 2];
            }
            field(ColumnValuesDisplayed62; ColumnValuesDisplayed[6, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 2];
            }
            field(ColumnValuesDisplayed72; ColumnValuesDisplayed[7, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 2];
            }
            field(ColumnValuesDisplayed82; ColumnValuesDisplayed[8, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 2];
            }
            field(ColumnValuesDisplayed92; ColumnValuesDisplayed[9, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 2];
            }
            field("ColumnValuesDisplayed[10,2]"; ColumnValuesDisplayed[10, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 2];
            }
            field(ColumnValuesDisplayed13; ColumnValuesDisplayed[1, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 3];
            }
            field(ColumnValuesDisplayed23; ColumnValuesDisplayed[2, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 3];
            }
            field(ColumnValuesDisplayed33; ColumnValuesDisplayed[3, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 3];
            }
            field(ColumnValuesDisplayed43; ColumnValuesDisplayed[4, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 3];
            }
            field(ColumnValuesDisplayed53; ColumnValuesDisplayed[5, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 3];
            }
            field(ColumnValuesDisplayed63; ColumnValuesDisplayed[6, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 3];
            }
            field(ColumnValuesDisplayed73; ColumnValuesDisplayed[7, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 3];
            }
            field(ColumnValuesDisplayed83; ColumnValuesDisplayed[8, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 3];
            }
            field(ColumnValuesDisplayed93; ColumnValuesDisplayed[9, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 3];
            }
            field("ColumnValuesDisplayed[10,3]"; ColumnValuesDisplayed[10, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 3];
            }
            field(ColumnValuesDisplayed14; ColumnValuesDisplayed[1, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 4];
            }
            field(ColumnValuesDisplayed24; ColumnValuesDisplayed[2, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 4];
            }
            field(ColumnValuesDisplayed34; ColumnValuesDisplayed[3, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 4];
            }
            field(ColumnValuesDisplayed44; ColumnValuesDisplayed[4, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 4];
            }
            field(ColumnValuesDisplayed54; ColumnValuesDisplayed[5, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 4];
            }
            field(ColumnValuesDisplayed64; ColumnValuesDisplayed[6, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 4];
            }
            field(ColumnValuesDisplayed74; ColumnValuesDisplayed[7, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 4];
            }
            field(ColumnValuesDisplayed84; ColumnValuesDisplayed[8, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 4];
            }
            field(ColumnValuesDisplayed94; ColumnValuesDisplayed[9, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 4];
            }
            field("ColumnValuesDisplayed[10,4]"; ColumnValuesDisplayed[10, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 4];
            }
            field(ColumnValuesDisplayed15; ColumnValuesDisplayed[1, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 5];
            }
            field(ColumnValuesDisplayed25; ColumnValuesDisplayed[2, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 5];
            }
            field(ColumnValuesDisplayed35; ColumnValuesDisplayed[3, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 5];
            }
            field(ColumnValuesDisplayed45; ColumnValuesDisplayed[4, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 5];
            }
            field(ColumnValuesDisplayed55; ColumnValuesDisplayed[5, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 5];
            }
            field(ColumnValuesDisplayed65; ColumnValuesDisplayed[6, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 5];
            }
            field(ColumnValuesDisplayed75; ColumnValuesDisplayed[7, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 5];
            }
            field(ColumnValuesDisplayed85; ColumnValuesDisplayed[8, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 5];
            }
            field(ColumnValuesDisplayed95; ColumnValuesDisplayed[9, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 5];
            }
            field("ColumnValuesDisplayed[10,5]"; ColumnValuesDisplayed[10, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 5];
            }
            field(ColumnValuesDisplayed16; ColumnValuesDisplayed[1, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 6];
            }
            field(ColumnValuesDisplayed26; ColumnValuesDisplayed[2, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 6];
            }
            field(ColumnValuesDisplayed36; ColumnValuesDisplayed[3, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 6];
            }
            field(ColumnValuesDisplayed46; ColumnValuesDisplayed[4, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 6];
            }
            field(ColumnValuesDisplayed56; ColumnValuesDisplayed[5, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 6];
            }
            field(ColumnValuesDisplayed66; ColumnValuesDisplayed[6, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 6];
            }
            field(ColumnValuesDisplayed76; ColumnValuesDisplayed[7, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 6];
            }
            field(ColumnValuesDisplayed86; ColumnValuesDisplayed[8, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 6];
            }
            field(ColumnValuesDisplayed96; ColumnValuesDisplayed[9, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 6];
            }
            field("ColumnValuesDisplayed[10,6]"; ColumnValuesDisplayed[10, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 6];
            }
            field(ColumnValuesDisplayed17; ColumnValuesDisplayed[1, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 7];
            }
            field(ColumnValuesDisplayed27; ColumnValuesDisplayed[2, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 7];
            }
            field(ColumnValuesDisplayed37; ColumnValuesDisplayed[3, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 7];
            }
            field(ColumnValuesDisplayed47; ColumnValuesDisplayed[4, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 7];
            }
            field(ColumnValuesDisplayed57; ColumnValuesDisplayed[5, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 7];
            }
            field(ColumnValuesDisplayed67; ColumnValuesDisplayed[6, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 7];
            }
            field(ColumnValuesDisplayed77; ColumnValuesDisplayed[7, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 7];
            }
            field(ColumnValuesDisplayed87; ColumnValuesDisplayed[8, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 7];
            }
            field(ColumnValuesDisplayed97; ColumnValuesDisplayed[9, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 7];
            }
            field("ColumnValuesDisplayed[10,7]"; ColumnValuesDisplayed[10, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 7];
            }
            field(ColumnValuesDisplayed18; ColumnValuesDisplayed[1, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 8];
            }
            field(ColumnValuesDisplayed28; ColumnValuesDisplayed[2, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 8];
            }
            field(ColumnValuesDisplayed38; ColumnValuesDisplayed[3, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 8];
            }
            field(ColumnValuesDisplayed48; ColumnValuesDisplayed[4, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 8];
            }
            field(ColumnValuesDisplayed58; ColumnValuesDisplayed[5, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 8];
            }
            field(ColumnValuesDisplayed68; ColumnValuesDisplayed[6, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 8];
            }
            field(ColumnValuesDisplayed78; ColumnValuesDisplayed[7, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 8];
            }
            field(ColumnValuesDisplayed88; ColumnValuesDisplayed[8, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 8];
            }
            field(ColumnValuesDisplayed98; ColumnValuesDisplayed[9, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 8];
            }
            field("ColumnValuesDisplayed[10,8]"; ColumnValuesDisplayed[10, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 8];
            }
            field(ColumnValuesDisplayed19; ColumnValuesDisplayed[1, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 9];
            }
            field(ColumnValuesDisplayed29; ColumnValuesDisplayed[2, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 9];
            }
            field(ColumnValuesDisplayed39; ColumnValuesDisplayed[3, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 9];
            }
            field(ColumnValuesDisplayed49; ColumnValuesDisplayed[4, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 9];
            }
            field(ColumnValuesDisplayed59; ColumnValuesDisplayed[5, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 9];
            }
            field(ColumnValuesDisplayed69; ColumnValuesDisplayed[6, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 9];
            }
            field(ColumnValuesDisplayed79; ColumnValuesDisplayed[7, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 9];
            }
            field(ColumnValuesDisplayed89; ColumnValuesDisplayed[8, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 9];
            }
            field(ColumnValuesDisplayed99; ColumnValuesDisplayed[9, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 9];
            }
            field("ColumnValuesDisplayed[10,9]"; ColumnValuesDisplayed[10, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 9];
            }
        }
    }
    actions
    {
        addfirst(Processing)
        {
            group(HISJobTemplate)
            {
                Caption = 'Job-Template';
                Image = Template;
                action(HISDeleteJobEvalTemplates)
                {
                    ApplicationArea = All;
                    Caption = 'Delete Job Eval. Templates';
                    Image = Delete;
                    //RunObject = report "HISDelete Job Eval. Templates";
                    trigger OnAction()
                    begin
                        Report.Run(50012);
                        CurrPage.Update();
                    end;
                }
                action(HISExcelExport)
                {
                    ApplicationArea = All;
                    Caption = 'Excel Export';
                    Image = Excel;
                    RunObject = report "HISJob Evaluation 2 Excel";
                }
            }
        }
        addlast(Category_Process)
        {
            actionref(HISDeleteJobEvalTemplates_Promoted; HISDeleteJobEvalTemplates) { }
        }
    }

    trigger OnOpenPage()
    begin
        GetEvalBook();
        SetHeadlines();
    end;

    trigger OnAfterGetRecord()
    begin
        CalcJobEvalFields(Rec);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if IsUpdating then
            exit;
        IsUpdating := true;
        CurrPage.Update(false);
        IsUpdating := false;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.Update(false);
    end;

    var
        GlobalEvalTemplateCode: Code[20];
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;
        IsUpdating: Boolean;

    local procedure CalcJobEvalFields(pJobEvalHeader: Record KVSPSAJobEvaluationTemplateHdr)
    var
        EvalTemplate: Record "KVSPSAEvaluation Template";
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        i, j, k : Integer;
    begin
        // Start HIS Ticket#200192065
        Clear(ColumnTextDisplayed);
        // Stop HIS Ticket#200192065

        EvalTemplate.Reset();
        EvalTemplate.SetRange("Evaluation Book Code", GlobalEvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;

            repeat
                JobEvalTemplLine.SetRange("Job No.", pJobEvalHeader."Job No.");
                JobEvalTemplLine.SetRange("Evaluation Book Code", GlobalEvalTemplateCode);
                JobEvalTemplLine.SetRange("Row No.", EvalTemplate."Row No.");
                for k := 1 to 4 do begin
                    // Start HIS Ticket#200192065
                    if j > ArrayLen(ColumnTextDisplayed, 2) then
                        exit;
                    // Stop HIS Ticket#200192065

                    if k = 1 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Input Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 2 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Evaluation Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 3 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount to Post"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 4 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount Posted Previous"
                        else
                            ColumnValuesDisplayed[i, j] := 0;

                    // Start HIS Ticket#200192065
                    //if i = 10 then begin
                    if i = ArrayLen(ColumnTextDisplayed, 1) then begin
                        // Stop HIS Ticket#200192065
                        i := 1;
                        j := j + 1;
                    end else
                        i := i + 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
    end;

    local procedure GetEvalBook()
    var
        EvalTemplate: Record "KVSPSAEvaluation Template";
    begin
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);
        if EvalTemplate.FindFirst() then
            GlobalEvalTemplateCode := EvalTemplate."Evaluation Book Code";
    end;

    local procedure SetHeadlines()
    var
        EvalTemplate: Record "KVSPSAEvaluation Template";
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        i, j, k : Integer;
    begin
        // Start HIS Ticket#200192065
        Clear(ColumnTextDisplayed);
        // Stop HIS Ticket#200192065

        EvalTemplate.SetRange("Evaluation Book Code", GlobalEvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;
            repeat
                for k := 1 to 4 do begin
                    // Start HIS Ticket#200192065
                    if j > ArrayLen(ColumnTextDisplayed, 2) then
                        exit;
                    // Stop HIS Ticket#200192065

                    if k = 1 then
                        ColumnTextDisplayed[i, j] := CopyStr(JobEvalTemplLine.FieldCaption("Input Amount") + ' ' + EvalTemplate.Description, 1, 79);
                    if k = 2 then
                        ColumnTextDisplayed[i, j] := CopyStr(JobEvalTemplLine.FieldCaption("Evaluation Amount") + ' ' + EvalTemplate.Description, 1, 79);
                    if k = 3 then
                        ColumnTextDisplayed[i, j] := CopyStr(JobEvalTemplLine.FieldCaption("Amount to Post") + ' ' + EvalTemplate.Description, 1, 79);
                    if k = 4 then
                        ColumnTextDisplayed[i, j] := CopyStr(JobEvalTemplLine.FieldCaption("Amount Posted Previous") + ' ' + EvalTemplate.Description, 1, 79);

                    // Start HIS Ticket#200192065
                    //if i = 10 then begin
                    if i = ArrayLen(ColumnTextDisplayed, 1) then begin
                        // Stop HIS Ticket#200192065
                        i := 1;
                        j += 1;
                    end else
                        i += 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
    end;
}
