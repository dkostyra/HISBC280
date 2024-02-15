#pragma implicitwith disable
page 50034 "HISAudit Types"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Types';
    CardPageID = "HISAudit Type Card";
    PageType = List;
    SourceTable = "HISAudit Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Type; Rec.Type) { }
                field("Area"; Rec."Area") { }
                field("Document Type"; Rec."Document Type") { }
                field("Document No. Filter"; Rec."Document No. Filter") { }
                field("Every Document"; Rec."Every Document") { }
                field("Job Status"; Rec."Job Status") { }
                field("Job Date Reference"; Rec."Job Date Reference") { }
                field("Job No. Filter"; Rec."Job No. Filter") { }
                field("Timespan after Job finished"; Rec."Timespan after Job finished")
                {
                    Caption = 'Timespan';
                }
                field("Profile Questionnaire Code"; Rec."Profile Questionnaire Code")
                {

                    trigger OnValidate()
                    begin
                        if Rec."Profile Questionnaire Code" <> '' then
                            Rec.TestField(Type, Rec.Type::Contact);
                    end;
                }
                field("Job Contacts"; Rec."Job Contacts") { }
                field(Mandatory; Rec.Mandatory) { }
                field(Optional; Rec.Optional) { }
                field("Relevant to Assessment"; Rec."Relevant to Assessment") { }
                field(Standard; Rec.Standard) { }
                field("No. of Audit Codes"; Rec."No. of Audit Codes") { }
                field("No. of Sequences"; Rec."No. of Sequences") { }
                field("No. of Audts"; Rec."No. of Audts") { }
                field("Mail Recipient"; Rec."Mail Recipient") { }
                field("Job Queue Processing"; Rec."Job Queue Processing") { }
                field("Job Audit"; Rec."Job Audit")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action(List)
            {
                Caption = 'Audit LIst';
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "HISAudit List";
                RunPageLink = "Audit Type" = FIELD(Type);
                RunPageOnRec = false;
                RunPageView = SORTING("Audit Type Code", "Audit Type", "Audit Reference");
            }
            action(Codes)
            {
                Caption = 'Audit Codes';
                Image = QuestionaireSetup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "HISAudit Codes";
                RunPageLink = "Audit Type" = FIELD(Code);
                RunPageView = SORTING(Code, "Audit Type")
                              ORDER(Ascending);
            }
            action("Sequenz Setup")
            {
                Caption = 'Sequence Setup';
                Image = SetupLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "HISAudit Sequence";
                RunPageLink = "Audit Type" = FIELD(Type),
                              "Audit Type Code" = FIELD(Code);
                RunPageView = SORTING("Audit Type", "Audit Type Code", "Audit Reference");
            }
            action("Work Package Filter Setup")
            {
                Caption = 'Work Package Filter Setup';
                Image = FilterLines;
                RunObject = Page "HISAudit Work Package Filters";
                RunPageLink = "Audit Code" = FIELD(Code);
                RunPageView = SORTING("Audit Code", "Work Package Code");
            }
            action(Refresh)
            {
                Image = AddAction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    pAuditToDo: Page "HISAudit To-Dos";
                begin
                    pAuditToDo.SetAuditType(Rec.Code);
                    pAuditToDo.RunModal;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Relevant to Assessment" := true;
        Rec."Job Status" := Rec."Job Status"::"not available";
    end;
}

#pragma implicitwith restore

