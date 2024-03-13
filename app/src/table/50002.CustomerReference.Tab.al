table 50002 "HISCustomer Reference"
{
    // 001 HIS198 DAKO 2021-02-02 Job No. required
    // 002 KT1477 DAKO 2021-03-08 Job No. added to Primary Key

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
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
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
        key(Key2; "Customer No.", Treated)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Customer Reference No.", "Customer No.", "Customer Name")
        {
        }
    }

    trigger OnDelete()
    begin
        CheckCustomerReferenceExist();
    end;

    trigger OnInsert()
    begin
        // HIS198.DAKO++
        OnInsertCustRef();
        // HIS198.DAKO--
        "User ID last modified" := UserId;
        "Date last modified" := Today;
    end;

    trigger OnModify()
    begin
        // HIS198.DAKO++
        OnInsertCustRef();
        // HIS198.DAKO--
        "User ID last modified" := UserId;
        "Date last modified" := Today;
    end;

    trigger OnRename()
    begin
        // HIS198.DAKO++
        OnInsertCustRef();
        // HIS198.DAKO--
        CheckCustomerReferenceExist();
    end;

    var
        Text001: Label 'The Combination of %1 %1 already exists for %3 %4';

    local procedure CheckCustomerReferenceExist() CustRefFound: Boolean
    var
        AdvLine: Record "KVSADVAdvance Planning Entry";
        BudgetLine: Record "KVSPSA Job Budget Line";
        PSPLine: Record KVSPSAJobPSPLine;
        ErrText001: Label 'Customer Reference is already used in %1 %2.';
    begin
        PSPLine.SetRange("HISCustomer Reference", xRec."Customer Reference No.");
        // HIS198.DAKO++
        PSPLine.SetRange("Job No.", "Job No.");
        // HIS198.DAKO--
        if PSPLine.FindFirst() then
            Error(ErrText001, PSPLine.TableCaption, PSPLine.GetPosition());
        AdvLine.SetRange("HISCustomer Reference No.", xRec."Customer Reference No.");
        // HIS198.DAKO++
        AdvLine.SetRange("Job No.", "Job No.");
        // HIS198.DAKO--
        if AdvLine.FindFirst() then
            Error(ErrText001, AdvLine.TableCaption, AdvLine.GetPosition());
        BudgetLine.SetRange("HISCustomer Reference", xRec."Customer Reference No.");
        // HIS198.DAKO++
        BudgetLine.SetRange("Job No.", "Job No.");
        // HIS198.DAKO
        if BudgetLine.FindFirst() then
            Error(ErrText001, BudgetLine.TableCaption, BudgetLine.GetPosition());
        CustRefFound := false;
    end;

    local procedure OnInsertCustRef()
    var
        irCustRef: Record "HISCustomer Reference";
    begin
        // HIS198.dako++
        TestField("Job No.");
        irCustRef.SetRange("Customer Reference No.", "Customer Reference No.");
        irCustRef.SetRange("Job No.", "Job No.");
        irCustRef.SetFilter("Customer No.", '<>%1', "Customer No.");
        if irCustRef.FindFirst() then
            Error(Text001, "Customer Reference No.", "Job No.", FieldCaption("Customer No."), "Customer No.");
        // HIS198.DAKO--
    end;
}
