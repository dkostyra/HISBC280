// TODO ECM File Plan for Audit
page 50033 "HISAudit Card"
{
    ApplicationArea = All;
    Caption = 'Audit Card';
    PageType = Card;
    SourceTable = "HISAudit Header";
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.") { }
                field(Description; Rec.Description) { }
                field("Audit Type Code"; Rec."Audit Type Code") { }
                field("Audit Type"; Rec."Audit Type") { }
                field("Audit Reference"; Rec."Audit Reference") { }
                field("Reference Name"; Rec."Reference Name") { }
                field("Job No."; Rec."Job No.") { }
                field("Job Description"; Rec."Job Description") { }
                field("Document Type"; Rec."Document Type") { }
                field("Document No."; Rec."Document No.") { }
                field(GetPostedDocNo; Rec.GetPostedDocNo())
                {
                    Caption = 'Posted Invoice No.';

                    trigger OnAssistEdit()
                    var
                        PurchInvHeader: Record "Purch. Inv. Header";
                        SalesInvHeader: Record "Sales Invoice Header";
                        PostedPurchaseInvoice: Page "Posted Purchase Invoice";
                        PostedSalesInvoice: Page "Posted Sales Invoice";
                        DocumentNumber: Code[20];
                    begin
                        DocumentNumber := Rec.GetPostedDocNo();
                        if Rec."Document Type" in [Rec."Document Type"::"Posted Purch. Invoice", Rec."Document Type"::"Purchase Invoice", Rec."Document Type"::"Purchase Rcpt."] then begin
                            PurchInvHeader.Get(DocumentNumber);
                            PurchInvHeader.SetRecFilter();
                            PostedPurchaseInvoice.SetTableView(PurchInvHeader);
                            PostedPurchaseInvoice.RunModal();
                        end else begin
                            SalesInvHeader.Get(DocumentNumber);
                            SalesInvHeader.SetRecFilter();
                            PostedSalesInvoice.SetTableView(SalesInvHeader);
                            PostedSalesInvoice.RunModal();
                        end;
                    end;
                }
                field("Responsible Resource No."; Rec."Responsible Resource No.") { }
                field(Status; Rec.Status) { }
                field(Rating; Rec.Rating)
                {
                    Editable = false;
                }
                field("Average Rating"; Rec."Average Rating") { }
            }
            part(AuditSubpage; "HISAudit Subpage")
            {
                SubPageLink = "Audit No." = field("No.");
            }
            group(Control50032)
            {
                ShowCaption = false;
                field("Salesperson/Purchaser Code"; Rec."Salesperson/Purchaser Code")
                {
                    Editable = false;
                }
                field("Date"; Rec.Date)
                {
                    Importance = Additional;
                }
                field("User ID"; Rec."User ID")
                {
                    Importance = Additional;
                }
                field("Relevant to Assessment"; Rec."Relevant to Assessment")
                {
                    Importance = Additional;
                }
                field(Optional; Rec.Optional)
                {
                    Editable = false;
                }
                field("Job Status"; Rec."Job Status")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(IgnoreJobStatus; Rec.IgnoreJobStatus)
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Mail sent"; Rec."Mail sent")
                {
                    Importance = Additional;
                }
                field("Sending Date Time"; Rec."Sending Date Time")
                {
                    Importance = Additional;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes) { }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Excel Export/Import")
            {
                Caption = 'Excel Export/Import';
                Image = Excel;

                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"HISAudit Card");
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Released);
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Open);
                end;
            }
            action(List)
            {
                Caption = 'Audit LIst';
                Image = ListPage;
                RunObject = page "HISAudit List";
                RunPageOnRec = true;
                RunPageView = sorting("Audit Type Code", "Audit Type", "Audit Reference");
            }
            action(ChangeRelevance)
            {
                Caption = 'Change Relenance';

                trigger OnAction()
                begin
                    if Confirm(TxtChangeRelevance, true, not Rec."Relevant to Assessment") then begin
                        Rec."Relevant to Assessment" := not Rec."Relevant to Assessment";
                        Rec.Modify();
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(Release_Promoted; Release)
                {
                }
                actionref(Reopen_Promoted; Reopen)
                {
                }
            }
            group(Category_Report)
            {
                actionref(List_Promoted; List)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        CurrPage.AuditSubpage.Page.SetPagelayout(IsOnlyBoolean());
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
#pragma warning disable AA0139        
        Rec."User ID" := UserId;
#pragma warning restore AA0139
        Rec.Date := WorkDate();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        AuditHeader: Record "HISAudit Header";
    begin
        if AuditHeader.Get(Rec."No.") then
            if Rec.Status = Rec.Status::Open then
                if not Confirm(TextConfirmRelease, true) then
                    exit(false);
    end;

    var
        TextConfirmRelease: Label 'Do you want to close this Audit with Status open?';
        TextErrExcelMap: Label 'No Released Excel Mapping for Page %1 found.';
        TxtChangeRelevance: Label 'Do you realy want to change the Field Relevant to Assesment to %1?';

    local procedure IsOnlyBoolean(): Boolean
    var
        AuditCode: Record "HISAudit Code";
    begin
        AuditCode.SetRange("Audit Type", Rec."Audit Type Code");
        AuditCode.SetRange("YesNo Question", false);
        if AuditCode.FindFirst() then
            exit(false)
        else
            exit(true);
    end;
}
