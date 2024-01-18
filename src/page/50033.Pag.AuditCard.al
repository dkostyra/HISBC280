page 50033 "HISAudit Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Card';
    PageType = Card;
    SourceTable = "HISAudit Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Audit Type Code"; Rec."Audit Type Code")
                {
                }
                field("Audit Type"; Rec."Audit Type")
                {
                }
                field("Audit Reference"; Rec."Audit Reference")
                {
                }
                field("Reference Name"; Rec."Reference Name")
                {
                }
                field("Job No."; Rec."Job No.")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field(GetPostedDocNo; Rec.GetPostedDocNo)
                {
                    Caption = 'Posted Invoice No.';

                    trigger OnAssistEdit()
                    var
                        DocNo: Code[20];
                        pSalesInv: Page "Posted Sales Invoice";
                        pPurchInv: Page "Posted Purchase Invoice";
                        rPurchInvHeader: Record "Purch. Inv. Header";
                        rSalesInvHeader: Record "Sales Invoice Header";
                    begin
                        DocNo := Rec.GetPostedDocNo;
                        if Rec."Document Type" in [Rec."Document Type"::"Posted Purch. Invoice", Rec."Document Type"::"Purchase Invoice", Rec."Document Type"::"Purchase Rcpt."] then begin
                            rPurchInvHeader.Get(DocNo);
                            rPurchInvHeader.SetRecFilter;
                            pPurchInv.SetTableView(rPurchInvHeader);
                            pPurchInv.RunModal;
                        end else begin
                            rSalesInvHeader.Get(DocNo);
                            rSalesInvHeader.SetRecFilter;
                            pSalesInv.SetTableView(rSalesInvHeader);
                            pSalesInv.RunModal;
                        end;
                    end;
                }
                field("Responsible Resource No."; Rec."Responsible Resource No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Rating; Rec.Rating)
                {
                    Editable = false;
                }
                field("Average Rating"; Rec."Average Rating")
                {
                }
            }
            part(AuditSubpage; "Audit Subpage")
            {
                SubPageLink = "Audit No." = FIELD("No.");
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
        area(factboxes)
        {
            systempart(Control50020; Notes)
            {
            }
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Excel Export/Import")
            {
                Caption = 'Excel Export/Import';
                Image = Excel;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";

                trigger OnAction()
                var
                    irExcelMapHeader: Record "Excel Mapping Header";
                    iExcelMapList: Page "Excel Mapping List";
                begin
                    // HIS114.DAKO++
                    Rec.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", PAGE::"Audit Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    Rec.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst then
                        Error(TextErrExcelMap, CurrPage.ObjectId);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal;
                    // HIS114.DAKO--
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Released);
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Validate(Status, Rec.Status::Open);
                end;
            }
            action(List)
            {
                Caption = 'Audit LIst';
                Image = ListPage;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                RunObject = Page "Audit List";
                RunPageOnRec = true;
                RunPageView = SORTING("Audit Type Code", "Audit Type", "Audit Reference");
            }
            action("Change Relenance")
            {
                Caption = 'Change Relenance';

                trigger OnAction()
                begin
                    if Confirm(TxtChangeRelevance, true, not Rec."Relevant to Assessment") then begin
                        Rec."Relevant to Assessment" := not Rec."Relevant to Assessment";
                        Rec.Modify;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // START ECM001.stw
        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        // STOP ECM001.stw
        IsBool := IsOnlyBoolean;
        CurrPage.AuditSubpage.PAGE.SetPagelayout(IsBool);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."User ID" := UserId;
        Rec.Date := WorkDate;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        // START ECM001.stw
        Rec.Next(Steps);
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        exit(Steps);
        // STOP ECM001.stw
    end;

    trigger OnOpenPage()
    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"HISAudit Header", 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"HISAudit Header", 1);
        // STOP ECM001.stw
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        AuditHeader: Record "HISAudit Header";
    begin
        if AuditHeader.Get(Rec."No.") then
            if Rec.Status = Rec.Status::Open then
                if not Confirm(TextConfirmRelease, true) then begin
                    exit(false);
                end;
    end;

    var
        TextErrExcelMap: Label 'No Released Excel Mapping for Page %1 found.';
        TextConfirmRelease: Label 'Do you want to close this Audit with Status open?';
        FilePlanActive: Boolean;
        QueryActive: Boolean;
        TxtChangeRelevance: Label 'Do you realy want to change the Field Relevant to Assesment to %1?';
        IsBool: Boolean;

    local procedure IsOnlyBoolean(): Boolean
    var
        AuditCode: Record "Audit Code";
    begin
        AuditCode.SetRange("Audit Type", Rec."Audit Type Code");
        AuditCode.SetRange("YesNo Question", false);
        if AuditCode.FindFirst then
            exit(false)
        else
            exit(true);
    end;
}

