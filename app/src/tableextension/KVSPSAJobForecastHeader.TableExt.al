#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
tableextension 50164 "HISKVSPSAJob Forecast Header" extends "KVSPSAJob Forecast Header"
#pragma warning restore AL0432 // TODO: - // ToDo : Forecast
{
    fields
    {
        field(50000; HISDegreeOfCompletion; Integer)
        {
            Caption = 'Degree of Completion (estimated)';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;
        }
        field(50001; "HISProject Phase"; Text[50])
        {
            Caption = 'Project Phase';
            DataClassification = CustomerContent;
        }
        field(50002; "HISStatus Summary"; Text[250])
        {
            Caption = 'Status Summary';
            DataClassification = CustomerContent;
        }
        field(50005; HISBudgetStatus; Enum HISStatusSignal)
        {
            Caption = 'Budget Status';
            DataClassification = CustomerContent;
        }
        field(50006; HISAppointmentStatus; Enum HISStatusSignal)
        {
            Caption = 'Appointment Status';
            DataClassification = CustomerContent;
        }
        field(50007; HISQualityStatus; Enum HISStatusSignal)
        {
            Caption = 'Quality Status';
            DataClassification = CustomerContent;
        }
        field(50008; HISResourceStatus; Enum HISStatusSignal)
        {
            Caption = 'Resource Status';
            DataClassification = CustomerContent;
        }
        field(50009; HISRiskStatus; Enum HISStatusSignal)
        {
            Caption = 'Risk Status';
            DataClassification = CustomerContent;
        }
        field(50010; HISAcceptanceDate; Date)
        {
            Caption = 'Acceptance Date';
            DataClassification = CustomerContent;
        }
        field(50600; HISJobResponsibilityCenter; Code[10])
        {
            Caption = 'Job Responsibility Center';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Responsibility Center";
        }
        field(50601; HISJobPersonResponsible; Code[20])
        {
            Caption = 'Job Person Responsible';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Resource;
        }
        field(50602; HISJobResponsibleName; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field(HISJobPersonResponsible)));
            Caption = 'Job Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50603; HISJobPersonResponsibleSubst; Code[20])
        {
            Caption = 'Job Person Responsible Substitute';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Resource;
        }
        field(50604; "HISJob Responsible Subst. Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field(HISJobPersonResponsibleSubst)));
            Caption = 'Job Responsible Substitute Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
