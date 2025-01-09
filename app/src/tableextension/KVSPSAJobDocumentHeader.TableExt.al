tableextension 50148 "HISKVSPSAJob Document Header" extends "KVSPSAJob Document Header"
{
    fields
    {
        modify("Language Code")
        {
            trigger OnAfterValidate()
            begin
                GetTranslation();
            end;
        }
        field(50000; "HISPurchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser";
        }
        field(50001; "HISYour order"; Text[20])
        {
            Caption = 'Your order';
            DataClassification = CustomerContent;
        }
        field(50002; "HISOrder No."; Text[20])
        {
            Caption = 'Order No.';
            DataClassification = CustomerContent;
        }
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            CalcFormula = sum("KVSPSAJob Document Line"."HISTotal Gross Weight" where(
                "Document Type" = field("Document Type"),
                "Document No." = field("No."),
                Type = const(Item)));
            Caption = 'Total Gross Weight';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact';
            DataClassification = CustomerContent;
        }
        field(50010; "HISShip-to Contact No."; Code[20])
        {
            Caption = 'Ship-to Contact No.';
            DataClassification = CustomerContent;
            TableRelation = Contact;

            trigger OnValidate()
            var
                rContact: Record Contact;
            begin
                if rContact.Get("HISShip-to Contact No.") then begin
                    "Ship-to Name" := rContact.Name;
                    "Ship-to Name 2" := rContact."Name 2";
                    "Ship-to Address" := rContact.Address;
                    "Ship-to Address 2" := rContact."Address 2";
                    "Ship-to City" := rContact.City;
                    "Ship-to Country/Region Code" := rContact."Country/Region Code";
                    "Ship-to County" := rContact.County;
                    "Ship-to Post Code" := rContact."Post Code";
                    "Ship-to Code" := '';
                end;
            end;
        }
        field(50015; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
            trigger OnValidate()
            var
                rCustomer: Record Customer;
            begin
                if rCustomer.Get("HISShip-to Customer No.") then begin
                    "Ship-to Name" := rCustomer.Name;
                    "Ship-to Name 2" := rCustomer."Name 2";
                    "Ship-to Address" := rCustomer.Address;
                    "Ship-to Address 2" := rCustomer."Address 2";
                    "Ship-to City" := rCustomer.City;
                    "Ship-to Country/Region Code" := rCustomer."Country/Region Code";
                    "Ship-to County" := rCustomer.County;
                    "Ship-to Post Code" := rCustomer."Post Code";
                    "Ship-to Code" := '';
                end;
            end;
        }
        field(50016; "HISShip-to Customer Address"; Code[20])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
            trigger OnValidate()
            var
                rShipToAddress: Record "Ship-to Address";
            begin
                if rShipToAddress.Get("HISShip-to Customer No.", "HISShip-to Customer Address") then begin
                    "Ship-to Name" := rShipToAddress.Name;
                    "Ship-to Name 2" := rShipToAddress."Name 2";
                    "Ship-to Address" := rShipToAddress.Address;
                    "Ship-to Address 2" := rShipToAddress."Address 2";
                    "Ship-to City" := rShipToAddress.City;
                    "Ship-to Country/Region Code" := rShipToAddress."Country/Region Code";
                    "Ship-to County" := rShipToAddress.County;
                    "Ship-to Post Code" := rShipToAddress."Post Code";
                    "Ship-to Code" := '';
                end;
            end;
        }
        field(59949; HISPrintTypeFlowFilter; Enum HISJobDocumentPrintingVariant)
        {
            Caption = 'Print Type Flow filter';
            FieldClass = FlowFilter;
        }
    }

    trigger OnInsert()
    begin
        Rec."HISPurchaser Code" := GetSalesPersonCode();
    end;

    internal procedure PrintUnpostedJobShipment(JobDocumentPrintingVariant: Enum HISJobDocumentPrintingVariant)
    var
        KVSPSAJobDocumentHeader: Record "KVSPSAJob Document Header";
        HISUnpostedJobShipment: Report "HIS Unposted Job - Shipment";
    begin
        Rec.UpdateUnitCostAndWeight(true);
        KVSPSAJobDocumentHeader.SetRange("No.", Rec."No.");
        KVSPSAJobDocumentHeader.SetRange(HISPrintTypeFlowFilter, JobDocumentPrintingVariant);
        HISUnpostedJobShipment.SetTableView(KVSPSAJobDocumentHeader);
        HISUnpostedJobShipment.RunModal();
    end;

    internal procedure UpdateUnitCostAndWeight(WithCommit: Boolean)
    var
        Item: Record Item;
        JobsSetup: Record "Jobs Setup";
        KVSPSAJobDocumentLine: Record "KVSPSAJob Document Line";
    begin
        JobsSetup.Get();
        if not JobsSetup."HISUpdUnitCost for Job Shipmt." then
            exit;
        KVSPSAJobDocumentLine.SetRange("Document Type", Rec."Document Type");
        KVSPSAJobDocumentLine.SetRange("Document No.", Rec."No.");
        KVSPSAJobDocumentLine.SetRange(Type, KVSPSAJobDocumentLine.Type::Item);
        if KVSPSAJobDocumentLine.FindSet(true) then begin
            repeat
                if Item.Get(KVSPSAJobDocumentLine."No.") then begin
                    KVSPSAJobDocumentLine.Validate("Unit Cost (LCY)", Item."Unit Cost");
                    KVSPSAJobDocumentLine.Validate("Net Weight", Item."Net Weight");
                    KVSPSAJobDocumentLine.Validate("Gross Weight", Item."Gross Weight");
                    KVSPSAJobDocumentLine.Modify();
                end;
            until KVSPSAJobDocumentLine.Next() = 0;
            if WithCommit then
                Commit();
        end;
    end;

    local procedure GetSalesPersonCode(): Code[20]
    var
        UserSetup: Record "User Setup";
    begin
        if not UserSetup.Get(UserId) then
            exit('');

        if UserSetup."Salespers./Purch. Code" = '' then
            exit('');

        exit(UserSetup."Salespers./Purch. Code");
    end;

    local procedure GetTranslation()
    var
        ItemLoc: Record Item;
        ItemTranslationLoc: Record "Item Translation";
        JobDocumentLineLoc: Record "KVSPSAJob Document Line";
        UoMLoc: Record "Unit of Measure";
        UoMTranslationLoc: Record "Unit of Measure Translation";
    begin
        JobDocumentLineLoc.Reset();
        JobDocumentLineLoc.SetRange("Document Type", Rec."Document Type");
        JobDocumentLineLoc.SetRange("Document No.", Rec."No.");
        JobDocumentLineLoc.SetFilter(Type, '%1|%2', JobDocumentLineLoc.Type::Item, JobDocumentLineLoc.Type::Resource);
        if not JobDocumentLineLoc.FindSet() then
            exit;

        repeat
            if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then
                if ItemTranslationLoc.Get(JobDocumentLineLoc."No.", JobDocumentLineLoc."Variant Code", Rec."Language Code") then begin
                    JobDocumentLineLoc.Description := ItemTranslationLoc.Description;
                    JobDocumentLineLoc."Description 2" := ItemTranslationLoc."Description 2";
                end;
            if UoMTranslationLoc.Get(JobDocumentLineLoc."Unit of Measure Code", Rec."Language Code") then
                JobDocumentLineLoc."Unit of Measure" := UoMTranslationLoc.Description;
            if Rec."Language Code" = '' then begin
                if JobDocumentLineLoc.Type = JobDocumentLineLoc.Type::Item then
                    if ItemLoc.Get(JobDocumentLineLoc."No.") then begin
                        JobDocumentLineLoc.Description := ItemLoc.Description;
                        JobDocumentLineLoc."Description 2" := ItemLoc."Description 2";
                    end;
                if UoMLoc.Get(JobDocumentLineLoc."Unit of Measure Code") then
                    JobDocumentLineLoc."Unit of Measure" := UoMLoc.Description;
            end;
            JobDocumentLineLoc.Modify();
        until JobDocumentLineLoc.Next() = 0;
    end;
}
