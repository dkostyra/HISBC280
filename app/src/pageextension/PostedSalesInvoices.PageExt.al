pageextension 50060 "HISPosted Sales Invoices" extends "Posted Sales Invoices"
{
    // #1..42
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    // 002 HIS248  2021-05-04  DAKO    200049949    New Field "Posting Description"
    // 003 HIS277  2021-06-15  DAKO    200052109    New Field "Your Reference"
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;

            }
        }
    }
    actions
    {
        addafter(CancelInvoice)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';

                Image = Answers;

                trigger OnAction()
                var
                    NewAuditManagement: Codeunit "HISNew Audit Management";
                begin
                    NewAuditManagement.CreateAudit(Enum::HISAuditTypes::Customer, Rec."Sell-to Customer No.", enum::HISAuditdocumenttypes::"Posted Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }
}

