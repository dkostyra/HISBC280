table 50022 "HISAudit Type"
{
    Caption = 'Audit Type';
    DrillDownPageID = "HISAudit Types";
    LookupPageID = "HISAudit Types";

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
        field(3; Type; enum HISAuditTypes)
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
                    if irAuSeq.FindSet(true) then begin
                        repeat
                            irAuSeq.Rename(Type, Code, irAuSeq."Audit Reference");
                        until irAuSeq.Next = 0;
                    end;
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
            CalcFormula = Count("HISAudit Code" WHERE("Audit Type" = FIELD(Code)));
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
            DataClassification = ToBeClassified;
        }
        //field(41; "Job Status"; Option)
        field(41; "Job Status"; enum HISAuditJobStatus)
        {
            Caption = 'Job Status';
            DataClassification = ToBeClassified;
            Description = 'KVS Extend Status with Lost';
            // OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost,not available';
            // OptionMembers = Planning,Quote,Open,Completed,,,,,Lost,"not available";

            trigger OnValidate()
            var
                JobPlanningLine: Record "Job Planning Line";
                JobPlanningLineReserve: Codeunit "Job Planning Line-Reserve";
            begin

            end;
        }
        field(42; "Area"; Option)
        {
            Caption = 'Area';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Purchase,Sales,Job';
            OptionMembers = " ",Purchase,Sales,Job;
        }
        field(43; "Job Audit"; Boolean)
        {
            Caption = 'Job Audit';
            DataClassification = ToBeClassified;
        }
        field(45; "Profile Questionnaire Code"; Code[20])
        {
            Caption = 'Profile Questionnaire Code';
            DataClassification = ToBeClassified;
            TableRelation = "Profile Questionnaire Header".Code;
        }
        field(46; "Timespan after Job finished"; DateFormula)
        {
            Caption = 'Timespan after Job finished';
            DataClassification = ToBeClassified;
        }
        field(47; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
            DataClassification = ToBeClassified;
        }
        field(48; "Every Document"; Boolean)
        {
            Caption = 'Every Document';
            DataClassification = ToBeClassified;
        }
        field(49; "Job Contacts"; Boolean)
        {
            Caption = 'Job Contacts';
            DataClassification = ToBeClassified;
        }
        field(50; "Job Date Reference"; Option)
        {
            Caption = 'Job Date Reference';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Creation Date,Starting Date,Ending Date,Closing Date,Postings Allowed Until';
            OptionMembers = " ","Creation Date","Starting Date","Ending Date","Closing Date","Postings Allowed Until";
        }
        field(51; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote,Order';
            OptionMembers = " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Order";
        }
        field(52; "Document No. Filter"; Text[30])
        {
            Caption = 'Document No. Filter';
            DataClassification = ToBeClassified;
        }
        field(53; "Job No. Filter"; Text[30])
        {
            Caption = 'Job No. Filter';
            DataClassification = ToBeClassified;
        }
        field(54; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            DataClassification = ToBeClassified;
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(100; "No. of Audts"; Integer)
        {
            CalcFormula = Count("HISAudit Header" WHERE("Audit Type Code" = FIELD(Code)));
            Caption = 'No. of Audts';
            FieldClass = FlowField;
        }
        field(101; "No. of Sequences"; Integer)
        {
            CalcFormula = Count("HISAudit Sequence Setup" WHERE("Audit Type Code" = FIELD(Code)));
            Caption = 'No. of Sequences';
            FieldClass = FlowField;
        }
        field(102; "Job Queue Processing"; Boolean)
        {
            Caption = 'Job Queue Processing';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        irAuditSeq: Record "HISAudit Sequence Setup";
        irAudit: Record "HISAudit Header";
        irAuditCode: Record "HISAudit Code";
    begin
        if Confirm('Möchten Sie wirklich alle Daten löschen (auch Audits), die mit %1 verbunden sind?', false, Code) then begin
            irAuditSeq.SetRange("Audit Type Code", Code);
            irAuditSeq.DeleteAll;

            irAudit.SetRange("Audit Type Code", Code);
            irAudit.DeleteAll;

            irAuditCode.SetRange("Audit Type", Code);
            irAuditCode.DeleteAll;

        end else
            Error('');
    end;

    var
        txtJobSTatusErr: Label 'Audit Type must be Job or Field "Job Audit" needs to be activated.';
        txtConfRelevant: Label 'Do you want to set %1 Audits to Relevant to Assessment = %2?';
}

