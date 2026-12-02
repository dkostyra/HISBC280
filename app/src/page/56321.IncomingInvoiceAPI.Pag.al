page 56321 "HISIncoming Invoice API"
{
    // OnPrem URL: http://<server>:<port>/<instance>/api/his/invoices/v1.0/companies(<id>)/incomingInvoices
    // Authentifizierung: NavUserPassword oder Windows Authentication
    PageType = API;
    APIPublisher = 'his';
    APIGroup = 'invoices';
    APIVersion = 'v1.0';
    EntityName = 'incomingInvoice';
    EntitySetName = 'incomingInvoices';
    SourceTable = "HISIncoming Invoice Buffer";
    ODataKeyFields = "Invoice ID";
    DelayedInsert = true;
    InsertAllowed = true;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(entryNo; Rec."Entry No.")
                {
                    Caption = 'Lfd.-Nr.';
                    Editable = false;
                }
                field(invoiceId; Rec."Invoice ID")
                {
                    Caption = 'ID der Eingangsrechnung';
                }
                field(vendorNo; Rec."Vendor No.")
                {
                    Caption = 'Kreditorennummer';
                }
                field(addressCode; Rec."Address Code")
                {
                    Caption = 'Adresskürzel';
                }
                field(invoiceNo; Rec."Invoice No.")
                {
                    Caption = 'Rechnungsnummer';
                }
                field(invoiceDate; Rec."Invoice Date")
                {
                    Caption = 'Rechnungsdatum';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Bezeichnung';
                }
                field(glAccountNo; Rec."G/L Account No.")
                {
                    Caption = 'Sachkonto';
                }
                field(postingAmount; Rec."Posting Amount")
                {
                    Caption = 'Buchungsbetrag';
                }
                field(transactionReference; Rec."Transaction Reference")
                {
                    Caption = 'Vorgangsbezug';
                }
                field(createdAt; Rec."Created At")
                {
                    Caption = 'Erstellt am';
                    Editable = false;
                }
            }
        }
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        IncomingInvoiceBuffer: Record "HISIncoming Invoice Buffer";
    begin
        if Rec."Invoice ID" = '' then
            exit(true);

        IncomingInvoiceBuffer.SetRange("Invoice ID", Rec."Invoice ID");
        if not IncomingInvoiceBuffer.IsEmpty() then begin
            IncomingInvoiceBuffer.FindFirst();
            Rec := IncomingInvoiceBuffer;
            exit(false); // Datensatz überspringen, kein Fehler
        end;

        exit(true);
    end;
}
