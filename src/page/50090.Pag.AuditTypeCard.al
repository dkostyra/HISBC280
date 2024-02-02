#pragma implicitwith disable
page 50090 "HISAudit Type Card"
{
    Caption = 'Audit Type Card';
    PageType = Card;
    SourceTable = "HISAudit Type";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code) { }
                field(Type; Rec.Type) { }
                field(Description; Rec.Description) { }
                field("Area"; Rec."Area") { }
                field("Document Type"; Rec."Document Type") { }
                field("Document No. Filter"; Rec."Document No. Filter") { }
                field("Purchase Order Type"; Rec."Purchase Order Type") { }
                field("Every Document"; Rec."Every Document") { }
                field("Job Audit"; Rec."Job Audit") { }
                field("Relevant to Assessment"; Rec."Relevant to Assessment") { }
                field("Timespan after Job finished"; Rec."Timespan after Job finished") { }
                field("Profile Questionnaire Code"; Rec."Profile Questionnaire Code") { }
                field(Optional; Rec.Optional) { }
                field(Mandatory; Rec.Mandatory) { }
                field(Standard; Rec.Standard) { }
                field("Job Queue Processing"; Rec."Job Queue Processing") { }
            }
            group(Job)
            {
                Caption = 'Job';
                field("Job Status"; Rec."Job Status") { }
                field("Job Date Reference"; Rec."Job Date Reference") { }
                field("Job No. Filter"; Rec."Job No. Filter") { }
                field("Job Contacts"; Rec."Job Contacts") { }
            }
            group(Info)
            {
                Caption = 'Info';
                field("No. of Audts"; Rec."No. of Audts") { }
                field("No. of Audit Codes"; Rec."No. of Audit Codes") { }
                field("No. of Sequences"; Rec."No. of Sequences") { }
                field("Mail Recipient"; Rec."Mail Recipient") { }
            }
            part("Audit Type Sequences"; "HISAudit Type Sequence  Sub")
            {
                Caption = 'Audit Type Sequences';
                SubPageLink = "Audit Type Code" = FIELD(Code), "Audit Type" = FIELD(Type);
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
}

#pragma implicitwith restore

