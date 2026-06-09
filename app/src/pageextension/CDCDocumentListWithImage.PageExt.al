// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-02  AnMa    200186187   New Object
pageextension 50640 HISCDCDocumentListWithImage extends "CDC Document List With Image"
{
    layout
    {
        // Start HIS Ticket#200186187 
        addbefore("No.")
        {
            field("HISProcessed by UserID"; Rec."HISProcessed by UserID")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        // Stop HIS Ticket#200186187
        addafter("Delegated To User ID")
        {
            field("HISE-Mail Date"; Rec."E-Mail Date") { ApplicationArea = All; }
            field("HISE-Mail Subject"; Rec."E-Mail Subject") { ApplicationArea = All; }
            field(HISVendorName; VendorName)
            {
                ApplicationArea = All;
                Caption = 'Vendor Name';
                Visible = false;
            }
        }
    }
    actions
    {
        addfirst(processing)
        {
            action(HISEditDocument)
            {
                Caption = 'Edit Document', comment = 'Beleg bearbeiten"';
                Image = Edit;
                ApplicationArea = All;
                Ellipsis = true;

                trigger OnAction()
                var
                    CNF_EditDocumentOpen: label 'The document is currently being edited by User %1.',
                    comment = 'Beleg wird aktuell von User %1 bearbeitet.';
                begin
                    PurchPayablesSetup.Get();
                    if not PurchPayablesSetup."HISDC Document User Lock" then
                        exit;

                    if Rec."HISProcessed by UserID" = '' then begin
                        Rec."HISProcessed by UserID" := UserId;
                        Rec.Modify(true);
                        CurrPage.Header.PAGE.SetEditableFromParent(true);
                    end else
                        if Rec."HISProcessed by UserID" <> Userid() then
                            Message(Strsubstno(CNF_EditDocumentOpen, rec."HISProcessed by UserID"))
                        else
                            CurrPage.Header.PAGE.SetEditableFromParent(true);
                    Commit();
                end;
            }
            action(HISFinishEditDocument)
            {
                Caption = 'Finish Edit Document', comment = 'Beleg bearbeiten beenden"';
                Image = DeleteAllBreakpoints;
                ApplicationArea = All;
                Ellipsis = true;
                trigger OnAction()
                begin
                    PurchPayablesSetup.Get();
                    if not PurchPayablesSetup."HISDC Document User Lock" then
                        exit;
                    if Rec."HISProcessed by UserID" = Userid() then begin
                        Rec."HISProcessed by UserID" := '';
                        Rec.Modify(true);
                    end;

                    CurrPage.Header.PAGE.SetEditableFromParent(false);
                    CurrPage.Header.Page.Update(true);
                    CurrPage.Update(false);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(MyAction1_Promoted; HISEditDocument)
            {
            }
            actionref(MyAction2_Promoted; HISFinishEditDocument)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Vendor: Record Vendor;
    begin
        if Vendor.Get(Rec."Source Record No.") then
            VendorName := Vendor.Name
        else
            VendorName := '';
    end;

    trigger OnAfterGetCurrRecord()
    begin
        PurchPayablesSetup.Get();
        if not PurchPayablesSetup."HISDC Document User Lock" then
            exit;

        CurrPage.Header.Page.SetEditableFromParent(rec."HISProcessed by UserID" = UserID());
        CurrPage.Header.Page.Update(true);
    end;

    trigger OnClosePage()
    var
        CDCDocument: Record "CDC Document";
    begin
        PurchPayablesSetup.Get();
        if not PurchPayablesSetup."HISDC Document User Lock" then
            exit;

        Clear(CDCDocument);
        CDCDocument.Setrange("HISProcessed by UserID", UserId());
        CDCDocument.Modifyall("HISProcessed by UserID", '');
    end;

    var
        PurchPayablesSetup: Record "Purchases & Payables Setup";
        VendorName: Text[100];
}
