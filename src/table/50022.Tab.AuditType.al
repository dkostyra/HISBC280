table 50022 "HISAudit Type"
{
    Caption = 'Audit Type';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISAudit Types";
    LookupPageId = "HISAudit Types";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        //field(3; Type; Option)
        field(3; Type; Enum HISAuditTypes)
        {
            Caption = 'Type';
            // OptionCaption = ' ,Vendor,Customer,Job,Contact';
            // OptionMembers = " ",Vendor,Customer,Job,Contact;

            trigger OnValidate()
            var
                irAuSeq: Record "HISAudit Sequence Setup";
            begin
                //CASE Type OF
                //  Type::Customer: Area := Area::Sales;
                //  Type::Vendor: Area := Area::Purchase;
                //END;
                if Type <> xRec.Type then begin
                    irAuSeq.SetRange("Audit Type Code", Code);
                    if irAuSeq.FindSet(true) then
                        repeat
                            irAuSeq.Rename(Type, Code, irAuSeq."Audit Reference");
                        until irAuSeq.Next() = 0;
                end;
            end;
        }
        field(5; "Relevant to Assessment"; Boolean)
        {
            Caption = 'Relevant to Assessment';

            trigger OnValidate()
            var
                AuditHeader: Record "HISAudit Header";
            begin
                AuditHeader.SetRange("Audit Type Code", Code);
                AuditHeader.SetRange("Relevant to Assessment", not "Relevant to Assessment");
                if AuditHeader.FindSet(true) then
                    if Confirm(txtConfRelevant, true, AuditHeader.Count, "Relevant to Assessment") then
                        AuditHeader.ModifyAll("Relevant to Assessment", "Relevant to Assessment");
            end;
        }
        field(10; "No. of Audit Codes"; Integer)
        {
            CalcFormula = count("HISAudit Code" where("Audit Type" = field(Code)));
            Caption = 'No. of Audit Codes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Mail Recipient"; Text[50])
        {
            Caption = 'Mail Recipient';
        }
        field(12; Standard; Boolean)
        {
            Caption = 'Standard';
        }
        field(13; Optional; Boolean)
        {
            Caption = 'Optional';
        }
        //field(41; "Job Status"; Option)
        field(41; "Job Status"; Enum HISAuditJobStatus)
        {
            Caption = 'Job Status';
            Description = 'KVS Extend Status with Lost';
        }
        field(42; "Area"; Option)
        {
            Caption = 'Area';
            OptionCaption = ' ,Purchase,Sales,Job';
            OptionMembers = " ",Purchase,Sales,Job;
        }
        field(43; "Job Audit"; Boolean)
        {
            Caption = 'Job Audit';
        }
        field(45; "Profile Questionnaire Code"; Code[20])
        {
            Caption = 'Profile Questionnaire Code';
            TableRelation = "Profile Questionnaire Header".Code;
        }
        field(46; "Timespan after Job finished"; DateFormula)
        {
            Caption = 'Timespan after Job finished';
        }
        field(47; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
        }
        field(48; "Every Document"; Boolean)
        {
            Caption = 'Every Document';
        }
        field(49; "Job Contacts"; Boolean)
        {
            Caption = 'Job Contacts';
        }
        field(50; "Job Date Reference"; Option)
        {
            Caption = 'Job Date Reference';
            OptionCaption = ' ,Creation Date,Starting Date,Ending Date,Closing Date,Postings Allowed Until';
            OptionMembers = " ","Creation Date","Starting Date","Ending Date","Closing Date","Postings Allowed Until";
        }
        field(51; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote,Order';
            OptionMembers = " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order";
        }
        field(52; "Document No. Filter"; Text[30])
        {
            Caption = 'Document No. Filter';
        }
        field(53; "Job No. Filter"; Text[30])
        {
            Caption = 'Job No. Filter';
        }
        field(54; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(100; "No. of Audts"; Integer)
        {
            CalcFormula = count("HISAudit Header" where("Audit Type Code" = field(Code)));
            Caption = 'No. of Audts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "No. of Sequences"; Integer)
        {
            CalcFormula = count("HISAudit Sequence Setup" where("Audit Type Code" = field(Code)));
            Caption = 'No. of Sequences';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Job Queue Processing"; Boolean)
        {
            Caption = 'Job Queue Processing';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        irAuditCode: Record "HISAudit Code";
        irAudit: Record "HISAudit Header";
        irAuditSeq: Record "HISAudit Sequence Setup";
    begin
        if Confirm('Möchten Sie wirklich alle Daten löschen (auch Audits), die mit %1 verbunden sind?', false, Code) then begin
            irAuditSeq.SetRange("Audit Type Code", Code);
            irAuditSeq.DeleteAll();

            irAudit.SetRange("Audit Type Code", Code);
            irAudit.DeleteAll();

            irAuditCode.SetRange("Audit Type", Code);
            irAuditCode.DeleteAll();

        end else
            Error('');
    end;

    var
        txtConfRelevant: Label 'Do you want to set %1 Audits to Relevant to Assessment = %2?';
}
