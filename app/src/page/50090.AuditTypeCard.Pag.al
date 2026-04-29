page 50090 "HISAudit Type Card"
{
    ApplicationArea = All;
    Caption = 'Audit Type Card';
    PageType = Card;
    SourceTable = "HISAudit Type";
    UsageCategory = None;

    layout
    {
        area(Content)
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
                field("Audit Period in Sequence Date"; Rec."Audit Period in Sequence Date") { }
                field("By Responsibility Center"; Rec."By Responsibility Center") { }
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
                field(IgnoreJobStatus; Rec.IgnoreJobStatus) { }
                field("Job Date Reference"; Rec."Job Date Reference") { }
                field("Job No. Filter"; Rec."Job No. Filter") { }
                field("Job Type Filter"; Rec."Job Type Filter") { }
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
                SubPageLink = "Audit Type Code" = field(Code), "Audit Type" = field(Type);
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(List)
            {
                Caption = 'Audit LIst';
                Image = ListPage;
                RunObject = page "HISAudit List";
                RunPageLink = "Audit Type" = field(Type);
                RunPageOnRec = false;
                RunPageView = sorting("Audit Type Code", "Audit Type", "Audit Reference");
            }
            action(Codes)
            {
                Caption = 'Audit Codes';
                Image = QuestionaireSetup;
                RunObject = page "HISAudit Codes";
                RunPageLink = "Audit Type" = field(Code);
                RunPageView = sorting(Code, "Audit Type")
                              order(ascending);
            }
            action(SequenceSetup)
            {
                Caption = 'Sequence Setup';
                Image = SetupLines;
                RunObject = page "HISAudit Sequence";
                RunPageLink = "Audit Type" = field(Type),
                              "Audit Type Code" = field(Code);
                RunPageView = sorting("Audit Type", "Audit Type Code", "Audit Reference");
            }
            action(WorkPackageFilterSetup)
            {
                Caption = 'Work Package Filter Setup';
                Image = FilterLines;
                RunObject = page "HISAudit Work Package Filters";
                RunPageLink = "Audit Code" = field(Code);
                RunPageView = sorting("Audit Code", "Work Package Code");
            }
            action(CreateTop20Vendors)
            {
                Caption = 'Top 20 Lieferanten erstellen';
                Image = Vendor;
                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    AuditMgt.CreateTop20VendorSequences(Rec.Code);
                end;
            }
            action(Refresh)
            {
                Caption = 'Refresh';
                Image = AddAction;
                trigger OnAction()
                var
                    pAuditToDo: Page "HISAudit To-Dos";
                begin
                    pAuditToDo.SetAuditType(Rec.Code);
                    pAuditToDo.RunModal();
                end;
            }
            action(ExcelExportImport)
            {
                Caption = 'Excel Export/Import';
                Image = Excel;
                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"HISAudit Type Card");
                end;
            }
            action(OpenAuditsOlderThan4Weeks)
            {
                Caption = 'Open Audits older 4 Weeks';
                Image = OpenWorksheet;
                trigger OnAction()
                var
                    AuditHeader: Record "HISAudit Header";
                    AuditList: Page "HISAudit List";
                begin
                    AuditHeader.SetRange("Audit Type Code", Rec.Code);
                    AuditHeader.SetRange(Status, AuditHeader.Status::Open);
                    AuditHeader.SetFilter(Date, '<%1', CalcDate('<-4W>', Today));
                    AuditList.SetTableView(AuditHeader);
                    AuditList.Run();
                end;
            }
            action(ReleasedAuditsGrade3to6)
            {
                Caption = 'Released Audits Grade 3-6';
                Image = FilterLines;
                trigger OnAction()
                var
                    AuditHeader: Record "HISAudit Header";
                    AuditList: Page "HISAudit List";
                begin
                    AuditHeader.SetRange("Audit Type Code", Rec.Code);
                    AuditHeader.SetRange(Status, AuditHeader.Status::Released);
                    AuditHeader.SetFilter(Rating, '..50');
                    AuditList.SetTableView(AuditHeader);
                    AuditList.Run();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(List_Promoted; List) { }
                actionref(Codes_Promoted; Codes) { }
                actionref(SequenceSetup_Promoted; SequenceSetup) { }
                actionref(Refresh_Promoted; Refresh) { }
                actionref(OpenAuditsOlderThan4Weeks_Promoted; OpenAuditsOlderThan4Weeks) { }
                actionref(ReleasedAuditsGrade3to6_Promoted; ReleasedAuditsGrade3to6) { }
            }
        }
    }
}
