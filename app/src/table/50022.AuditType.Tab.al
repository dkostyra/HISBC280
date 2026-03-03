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
        field(3; Type; Enum HISAuditType)
        {
            Caption = 'Type';

            trigger OnValidate()
            var
                AuditSequenceSetup: Record "HISAudit Sequence Setup";
            begin
                if Type <> xRec.Type then begin
                    AuditSequenceSetup.SetRange("Audit Type Code", Code);
                    if AuditSequenceSetup.FindSet(true) then
                        repeat
                            AuditSequenceSetup.Rename(Type, Code, AuditSequenceSetup."Audit Reference");
                        until AuditSequenceSetup.Next() = 0;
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
                    if Confirm(QuestSetAuditsToRelevantToAssessmentLabel, true, AuditHeader.Count, "Relevant to Assessment") then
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
        field(41; "Job Status"; Enum HISAuditJobStatus)
        {
            Caption = 'Job Status';
        }
        field(42; "Area"; Enum HISAuditTypeArea)
        {
            Caption = 'Area';
        }
        field(43; "Job Audit"; Boolean)
        {
            Caption = 'Job Audit';
        }
        field(44; IgnoreJobStatus; Boolean)
        {
            Caption = 'Ignore Job Status';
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
        field(50; "Job Date Reference"; Enum HISAuditJobDateReference)
        {
            Caption = 'Job Date Reference';
        }
        field(51; "Document Type"; Enum HISAuditDocumentType)
        {
            Caption = 'Document Type';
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
        field(55; "Job Type Filter"; Code[20])
        {
            Caption = 'Job Type Filter';
            TableRelation = "KVSPSAJob Type";
        }
        field(56; "Audit Period in Sequence Date"; Boolean)
        {
            Caption = 'Audit Period in Sequence Date range';
            trigger OnValidate()
            var
                AuditSeqenceSetup: Record "HISAudit Sequence Setup";
                ConfirmLabel: Label 'All Sequences will be set to Period once. Do you want to continue? Period Always is also valid.';
            begin
                if "Audit Period in Sequence Date" then
                    if Confirm(ConfirmLabel) then begin
                        AuditSeqenceSetup.SetRange("Audit Type Code", Rec.Code);
                        AuditSeqenceSetup.ModifyAll("Audit Period", enum::HISAuditPeriod::Once);
                    end;
            end;
        }
        field(80; "By Responsibility Center"; Boolean)
        {
            caption = 'By Responsibility Center';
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
        AuditCode: Record "HISAudit Code";
        AuditHeader: Record "HISAudit Header";
        AuditSequenceSetup: Record "HISAudit Sequence Setup";
    begin
        if Confirm(QuestDeleteAuditsOnDeleteAuditType, false, Code) then begin
            AuditSequenceSetup.SetRange("Audit Type Code", Code);
            AuditSequenceSetup.DeleteAll();

            AuditHeader.SetRange("Audit Type Code", Code);
            AuditHeader.DeleteAll();

            AuditCode.SetRange("Audit Type", Code);
            AuditCode.DeleteAll();

        end else
            Error('');
    end;

    var
        QuestDeleteAuditsOnDeleteAuditType: Label 'All existing Audits of %1 will be deleted. Do you really want to continue?';
        QuestSetAuditsToRelevantToAssessmentLabel: Label 'Do you want to set %1 Audits to Relevant to Assessment = %2?';
}
