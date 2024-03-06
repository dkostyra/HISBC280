#pragma implicitwith disable
pageextension 50059 "HISPosted Sales Shipments" extends "Posted Sales Shipments"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    actions
    {
        addafter(PrintCertificateofSupply)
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
                    HisMgt.CreateAudit(2 /*Customer*/, Rec."Sell-to Customer No.", 3 /*Posted Sales Shipment*/, Rec."No.", '');
                    // HIS140.DAKO--
                end;
            }
        }
    }
}

#pragma implicitwith restore
