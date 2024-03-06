#pragma implicitwith disable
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
                Description = 'HIS New';
                Visible = false;
            }
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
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
                Description = 'HIS New';
                Image = Answers;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                begin
                    // HIS140.DAKO++
                    HisMgt.CreateAudit(2 /*Customer*/, Rec."Sell-to Customer No.", 6 /*Posted Sales Invoice*/, Rec."No.", '');
                    // HIS140.DAKO--
                end;
            }
        }
    }
}

#pragma implicitwith restore
