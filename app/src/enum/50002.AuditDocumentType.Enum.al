enum 50002 HISAuditDocumentType
{
    Caption = 'Audit Document Type';

    value(0; Empty) { Caption = '', Locked = true; }
    value(1; "Purchase Rcpt.") { Caption = 'Purchase Rcpt.'; }
    value(2; "Purchase Invoice") { Caption = 'Purchase Invoice'; }
    value(3; "Sales Shipment") { Caption = 'Sales Shipment'; }
    value(4; "Sales Invoice") { Caption = 'Sales Invoice'; }
    value(5; "Posted Purch. Invoice") { Caption = 'Posted Purch. Invoice'; }
    value(6; "Posted Sales Invoice") { Caption = 'Posted Sales Invoice'; }
    value(7; Quote) { Caption = 'Quote'; }
    value(8; "Purchase Order") { Caption = 'Purchase Order'; }
}