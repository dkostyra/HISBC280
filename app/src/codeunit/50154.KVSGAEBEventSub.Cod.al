codeunit 50155 HISKVSGAEBEventSub
{
    [EventSubscriber(ObjectType::Report, Report::"KVSGAEB MapDocLines", OnAfterInsertMappingToDocLines, '', false, false)]
    local procedure OnAfterInsertMappingToDocLines(var DocLinesVar: Record "KVSGAEB Document Lines")
    begin
        DocLinesVar.AutomaticCalcBOMList(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSGAEB Document Header", OnBeforeTestCustomer, '', false, false)]
    local procedure OnBeforeTestCustomer(var DocumentHeader: Record "KVSGAEB Document Header"; var IsHandled: Boolean)
    begin
        IsHandled := DocumentHeader."HISSell-to Contact No." <> '';
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSGAEB Document Header", OnAfterFinishTransferSalesLines, '', false, false)]
    local procedure OnAfterFinishTransferSalesLines(var SalesHeaderVar: Record "Sales Header")
    var
        GAEBQuote: Record "KVSGAEB Document Header";
    begin
        GAEBQuote.SetRange("related Quote", SalesHeaderVar."No.");
        if not GAEBQuote.FindFirst() then
            exit;
        if GAEBQuote."HISSell-to Contact No." <> '' then
            GAEBQuote.TestField("HISSell-to Customer Templ. Code");

        SalesHeaderVar.Validate("Sell-to Customer Templ. Code", GAEBQuote."HISSell-to Customer Templ. Code");
        SalesHeaderVar.Validate("Sell-to Contact No.", GAEBQuote."HISSell-to Contact No.");
    end;

    // // TODO Check if Event Publisher exists after Update to BC26
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGAEB Job Subscriber", KVSPSAGAEBOnBeforeCreateJobAfterConfirmQuote, '', false, false)]
    // local procedure CreateCustomerOnBeforeCreateJobAfterConfirmQuote(var DocumentHeader: Record "KVSGAEB Document Header")
    // var
    //     Cont: Record Contact;
    //     Customer: Record Customer;
    //     ConfirmManagement: Codeunit "Confirm Management";
    //     SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    //     CustNo: Code[20];
    //     Text035: Label 'You cannot create Job unless you specify a customer.\\Do you want to create customer(s) now?', Comment = 'Sie können Projekte nicht erstellen, solange Sie keinen Debitor angegeben haben.\\Möchten Sie jetzt einen Debitor erstellen?';
    // begin
    //     if DocumentHeader."Sell-to Customer No." <> '' then
    //         exit;

    //     if not ConfirmManagement.GetResponseOrDefault(Text035, true) then
    //         exit;

    //     SingleInstanceMgt.SetCustFromGAEBQuote(true);

    //     DocumentHeader.TestField("HISSell-to Contact No.");
    //     DocumentHeader.TestField("HISSell-to Customer Templ. Code");
    //     GetContact(Cont, DocumentHeader."HISSell-to Contact No.");
    //     CustNo := Cont.CreateCustomerFromTemplate(DocumentHeader."HISSell-to Customer Templ. Code");
    //     Customer.Get(CustNo);
    //     UpdateGAEBQuote(DocumentHeader, Customer);

    //     SingleInstanceMgt.SetCustFromGAEBQuote(false);
    // end;

    local procedure GetContact(var Contact: Record Contact; ContactNo: Code[20])
    begin
        Contact.Get(ContactNo);
        if (Contact.Type = Contact.Type::Person) and (Contact."Company No." <> '') then
            Contact.Get(Contact."Company No.");
    end;

    local procedure UpdateGAEBQuote(var DocumentHeader: Record "KVSGAEB Document Header"; Customer: Record Customer)
    begin
        DocumentHeader.Get(DocumentHeader."No.", DocumentHeader."Document Type", DocumentHeader."Version No.");
        DocumentHeader."Sell-to Customer No." := Customer."No.";
        DocumentHeader."Sell-to Customer Name" := Customer.Name;
        DocumentHeader."HISSell-to Customer Templ. Code" := '';
        DocumentHeader."Salesperson Code" := Customer."Salesperson Code";
        DocumentHeader.Modify(true);
    end;
}