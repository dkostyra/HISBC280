tableextension 50045 "HISRequisition Line" extends "Requisition Line"
{
    fields
    {


        modify("Vendor No.")
        {
            trigger OnAfterValidate()
            begin
                CalcFields("HISVendor Name")
            end;
        }

        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("KVSPSAJob No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", rJob."No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50001; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                "HISShip-to Customer No." := '';
                "HISShip-to Customer Address" := '';
                if "HISShip-to Vendor No." = '' then
                    "HISShip-to Vendor Address" := '';
            end;
        }
        field(50002; "HISShip-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            DataClassification = CustomerContent;
            TableRelation = "Order Address".Code where("Vendor No." = field("HISShip-to Vendor No."));
        }
        field(50003; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;

            trigger OnValidate()
            begin
                "HISShip-to Vendor No." := '';
                "HISShip-to Vendor Address" := '';
                if "HISShip-to Customer No." = '' then
                    "HISShip-to Customer Address" := '';
            end;
        }
        field(50004; "HISShip-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));
        }
        field(50005; "HISShip-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                lrJob: Record Job;
            begin
                if "HISShip-to Job Address" then begin
                    TestField("KVSPSAJob No.");
                    lrJob.Get("KVSPSAJob No.");
                    Validate("HISShip-to Customer No.", lrJob."Sell-to Customer No.");
                    if lrJob."Ship-to Code" <> '' then
                        Validate("HISShip-to Customer Address", lrJob."Ship-to Code");
                end else
                    Validate("HISShip-to Customer No.", '');
            end;
        }
        field(50006; "HISTo-Do No."; Code[10])
        {
            Caption = 'To-Do No.';
            DataClassification = CustomerContent;
            Editable = true;

            trigger OnLookup()
            var
                JobBudgetLineLoc: Record "KVSPSA Job Budget Line";
                JobBudgetLinePageLoc: Page KVSPSAJobBudgetList;
            begin
                TestField("KVSPSAJob No.");
                JobBudgetLinePageLoc.LookupMode(true);

                JobBudgetLineLoc.SetCurrentKey("Job No.", Active, "To-Do No.");
                JobBudgetLineLoc.SetRange("Job No.", "KVSPSAJob No.");
                JobBudgetLineLoc.SetRange(Active, true);
                JobBudgetLinePageLoc.SetTableView(JobBudgetLineLoc);
                if "KVSPSATo-Do No." <> '' then begin
                    JobBudgetLineLoc.SetRange("To-Do No.", "KVSPSATo-Do No.");
                    if JobBudgetLineLoc.FindFirst() then
                        JobBudgetLinePageLoc.SetRecord(JobBudgetLineLoc);
                    JobBudgetLineLoc.SetRange("To-Do No.");
                end;

                if JobBudgetLinePageLoc.RunModal() = Action::LookupOK then begin
                    JobBudgetLinePageLoc.GetRecord(JobBudgetLineLoc);
                    Validate("KVSPSATo-Do No.", JobBudgetLineLoc."To-Do No.");
                end;
            end;
        }
        field(50007; "HISVendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "User Setup"."User ID";
        }
        field(50031; "HISCauser of Demand Name"; Text[80])
        {
            CalcFormula = lookup(User."Full Name" where("User Name" = field("HISCauser of Demand")));
            Caption = 'Causer of Demand Name';
            Editable = false;
            FieldClass = FlowField;
        }

    }
    keys
    {
        key(HISKey1; "HISShip-to Vendor No.", "HISShip-to Vendor Address", "HISShip-to Customer No.", "HISShip-to Customer Address")
        {
        }

    }
}
