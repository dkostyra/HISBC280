tableextension 50024 "HISKVSGAEB Document Header" extends "KVSGAEB Document Header"
{
    fields
    {
        field(50000; "HISSell-to Contact No."; Code[20])
        {
            Caption = 'Sell-to Contact No.';
            DataClassification = CustomerContent;
            TableRelation = Contact;

            trigger OnLookup()
            begin
                SelltoContactLookup();
            end;

            trigger OnValidate()
            var
                Cont: Record Contact;
            begin
                if "HISSell-to Contact No." <> '' then
                    if Cont.Get("HISSell-to Contact No.") then
                        Cont.CheckIfPrivacyBlockedGeneric();

                if "HISSell-to Contact No." <> '' then
                    if Cont.Get("HISSell-to Contact No.") then
                        if ("Salesperson Code" = '') and (Cont."Salesperson Code" <> '') then
                            Validate("Salesperson Code", Cont."Salesperson Code");

                UpdateSellToCustTemplateCode();
            end;
        }
        field(50001; "HISSell-to Customer Templ. Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sell-to Customer Template Code';
            TableRelation = "Customer Templ.";
        }
    }

    procedure SelltoContactLookup(): Boolean
    var
        Contact: Record Contact;
        ContactBusinessRelation: Record "Contact Business Relation";
    begin
        if "Sell-to Customer No." <> '' then
            if Contact.Get("HISSell-to Contact No.") then
                Contact.SetRange("Company No.", Contact."Company No.")
            else
                if ContactBusinessRelation.FindByRelation(ContactBusinessRelation."Link to Table"::Customer, "Sell-to Customer No.") then
                    Contact.SetRange("Company No.", ContactBusinessRelation."Contact No.")
                else
                    Contact.SetRange("No.", '');

        if "HISSell-to Contact No." <> '' then
            if Contact.Get("HISSell-to Contact No.") then;
        if Page.RunModal(0, Contact) = Action::LookupOK then begin
            xRec := Rec;
            CurrFieldNo := FieldNo("HISSell-to Contact No.");
            Validate("HISSell-to Contact No.", Contact."No.");
            exit(true);
        end;
        exit(false);
    end;

    local procedure UpdateSellToCustTemplateCode()
    begin
        if ("Document Type" = "Document Type"::Quote) and ("Sell-to Customer No." = '') and ("HISSell-to Customer Templ. Code" = '')
        then
            Validate("HISSell-to Customer Templ. Code", SelectSalesHeaderNewCustomerTemplate());
    end;

    local procedure SelectSalesHeaderNewCustomerTemplate(): Code[20]
    var
        Contact: Record Contact;
        ConfirmManagement: Codeunit "Confirm Management";
        SelectCustomerTemplateQst: Label 'Do you want to select the customer template?';
    begin
        Contact.Get("HISSell-to Contact No.");
        if (Contact.Type = Contact.Type::Person) and (Contact."Company No." <> '') then
            Contact.Get(Contact."Company No.");
        if not Contact.ContactToCustBusinessRelationExist() then
            if ConfirmManagement.GetResponse(SelectCustomerTemplateQst, false) then begin
                Commit();
                exit(Contact.LookupNewCustomerTemplate());
            end;
    end;
}