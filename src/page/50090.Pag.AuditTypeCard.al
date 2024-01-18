page 50090 "HISAudit Type Card"
{
    Caption = 'Audit Type Card';
    PageType = Card;
    SourceTable = "Audit Type";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Type; Type)
                {
                }
                field(Description; Description)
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
                field("Purchase Order Type"; "Purchase Order Type")
                {
                }
                field("Every Document"; "Every Document")
                {
                }
                field("Job Audit"; "Job Audit")
                {
                }
                field("Relevant to Assessment"; "Relevant to Assessment")
                {
                }
                field("Timespan after Job finished"; "Timespan after Job finished")
                {
                }
                field("Profile Questionnaire Code"; "Profile Questionnaire Code")
                {
                }
                field(Optional; Optional)
                {
                }
                field(Mandatory; Mandatory)
                {
                }
                field(Standard; Standard)
                {
                }
                field("Job Queue Processing"; "Job Queue Processing")
                {
                }
            }
            group(Job)
            {
                Caption = 'Job';
                field("Job Status"; "Job Status")
                {
                }
                field("Job Date Reference"; "Job Date Reference")
                {
                }
                field("Job No. Filter"; "Job No. Filter")
                {
                }
                field("Job Contacts"; "Job Contacts")
                {
                }
            }
            group(Info)
            {
                Caption = 'Info';
                field("No. of Audts"; "No. of Audts")
                {
                }
                field("No. of Audit Codes"; "No. of Audit Codes")
                {
                }
                field("No. of Sequences"; "No. of Sequences")
                {
                }
                field("Mail Recipient"; "Mail Recipient")
                {
                }
            }
            part("Audit Type Sequences"; "Audit Type Sequence  Sub")
            {
                Caption = 'Audit Type Sequences';
                SubPageLink = "Audit Type Code" = FIELD (Code),
                              "Audit Type" = FIELD (Type);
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
}

