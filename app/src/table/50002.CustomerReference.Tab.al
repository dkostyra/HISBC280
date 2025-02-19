table 50002 "HISCustomer Reference"
{
    Caption = 'Customer Reference';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISCustomer References";
    LookupPageId = "HISCustomer References";

    fields
    {
        field(2; "Customer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
        }
        field(3; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
        }
        field(4; "Customer Name"; Text[100])
        {
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Caption = 'Customer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; Treated; Boolean)
        {
            Caption = 'Treated';
        }
        field(6; "User ID last modified"; Code[50])
        {
            Caption = 'User ID last modified';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(7; "Date last modified"; Date)
        {
            Caption = 'Date last modified';
        }
        field(8; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
        }
    }

    keys
    {
        key(Key1; "Customer No.", "Customer Reference No.", "Job No.")
        {
            Clustered = true;
        }
        key(Key2; "Customer No.", Treated) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer Reference No.", "Customer No.", "Customer Name") { }
    }

    trigger OnInsert()
    begin
        CheckIfCustomerReferenceAlreadyExists();
        "User ID last modified" := CopyStr(UserId, 1, MaxStrLen("User ID last modified"));
        "Date last modified" := Today;
    end;

    trigger OnModify()
    begin
        CheckIfCustomerReferenceAlreadyExists();
        "User ID last modified" := CopyStr(UserId, 1, MaxStrLen("User ID last modified"));
        "Date last modified" := Today;
    end;

    trigger OnDelete()
    begin
        CheckCustomerReferenceIsUsed();
    end;

    trigger OnRename()
    begin
        CheckIfCustomerReferenceAlreadyExists();
        CheckCustomerReferenceIsUsed();
    end;

    local procedure CheckCustomerReferenceIsUsed() CustRefFound: Boolean
    var
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        JobPSPLine: Record KVSPSAJobPSPLine;
        CustomerReferenceAlreadyExistsLabel: Label 'Customer Reference is already used in %1 %2.';
    begin
        if xRec."Customer Reference No." <> '' then begin
            JobPSPLine.SetRange("HISCustomer Reference", xRec."Customer Reference No.");
            JobPSPLine.SetRange("Job No.", "Job No.");
            if JobPSPLine.FindFirst() then
                Error(CustomerReferenceAlreadyExistsLabel, JobPSPLine.TableCaption, JobPSPLine.GetPosition());

            AdvancePlanningEntry.SetRange("HISCustomer Reference No.", xRec."Customer Reference No.");
            AdvancePlanningEntry.SetRange("Job No.", "Job No.");
            if AdvancePlanningEntry.FindFirst() then
                Error(CustomerReferenceAlreadyExistsLabel, AdvancePlanningEntry.TableCaption, AdvancePlanningEntry.GetPosition());
            JobBudgetLine.SetRange("HISCustomer Reference", xRec."Customer Reference No.");
            JobBudgetLine.SetRange("Job No.", "Job No.");
            if JobBudgetLine.FindFirst() then
                Error(CustomerReferenceAlreadyExistsLabel, JobBudgetLine.TableCaption, JobBudgetLine.GetPosition());
        end;
        CustRefFound := false;
    end;

    local procedure CheckIfCustomerReferenceAlreadyExists()
    var
        CustomerReference: Record "HISCustomer Reference";
        CustomerReferenceExistsErr: Label 'The Combination of %1 %2 already exists for %3 %4', Comment = '%1 Reference No, %2 Job No., %3 Fieldcaption Customer No., %4 Customer No.';
    begin
        TestField("Job No.");
        CustomerReference.SetRange("Customer Reference No.", "Customer Reference No.");
        CustomerReference.SetRange("Job No.", "Job No.");
        CustomerReference.SetFilter("Customer No.", '<>%1', "Customer No.");
        if not CustomerReference.IsEmpty then
            Error(CustomerReferenceExistsErr, "Customer Reference No.", "Job No.", FieldCaption("Customer No."), "Customer No.");
    end;
}
