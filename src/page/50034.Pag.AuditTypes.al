page 50034 "HISAudit Types"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Types';
    CardPageID = "Audit Type Card";
    PageType = List;
    SourceTable = "Audit Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field("Area"; Area)
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Document No. Filter"; "Document No. Filter")
                {
                }
                field("Every Document"; "Every Document")
                {
                }
                field("Job Status"; "Job Status")
                {
                }
                field("Job Date Reference"; "Job Date Reference")
                {
                }
                field("Job No. Filter"; "Job No. Filter")
                {
                }
                field("Timespan after Job finished"; "Timespan after Job finished")
                {
                    Caption = 'Timespan';
                }
                field("Profile Questionnaire Code"; "Profile Questionnaire Code")
                {

                    trigger OnValidate()
                    begin
                        if "Profile Questionnaire Code" <> '' then
                            TestField(Type, Type::Contact);
                    end;
                }
                field("Job Contacts"; "Job Contacts")
                {
                }
                field(Mandatory; Mandatory)
                {
                }
                field(Optional; Optional)
                {
                }
                field("Relevant to Assessment"; "Relevant to Assessment")
                {
                }
                field(Standard; Standard)
                {
                }
                field("No. of Audit Codes"; "No. of Audit Codes")
                {
                }
                field("No. of Sequences"; "No. of Sequences")
                {
                }
                field("No. of Audts"; "No. of Audts")
                {
                }
                field("Mail Recipient"; "Mail Recipient")
                {
                }
                field("Job Queue Processing"; "Job Queue Processing")
                {
                }
                field("Job Audit"; "Job Audit")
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
                RunObject = Page "Audit List";
                RunPageLink = "Audit Type" = FIELD (Type);
                RunPageOnRec = false;
                RunPageView = SORTING ("Audit Type Code", "Audit Type", "Audit Reference");
            }
            action(Codes)
            {
                Caption = 'Audit Codes';
                Image = QuestionaireSetup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Audit Codes";
                RunPageLink = "Audit Type" = FIELD (Code);
                RunPageView = SORTING (Code, "Audit Type")
                              ORDER(Ascending);
            }
            action("Sequenz Setup")
            {
                Caption = 'Sequence Setup';
                Image = SetupLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Audit Sequence";
                RunPageLink = "Audit Type" = FIELD (Type),
                              "Audit Type Code" = FIELD (Code);
                RunPageView = SORTING ("Audit Type", "Audit Type Code", "Audit Reference");
            }
            action("Work Package Filter Setup")
            {
                Caption = 'Work Package Filter Setup';
                Image = FilterLines;
                RunObject = Page "Audit Work Package Filters";
                RunPageLink = "Audit Code" = FIELD (Code);
                RunPageView = SORTING ("Audit Code", "Work Package Code");
            }
            action(Refresh)
            {
                Image = AddAction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    pAuditToDo: Page "Audit To-Dos";
                begin
                    pAuditToDo.SetAuditType(Code);
                    pAuditToDo.RunModal;
                end;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Relevant to Assessment" := true;
        "Job Status" := "Job Status"::"not available";
    end;
}

