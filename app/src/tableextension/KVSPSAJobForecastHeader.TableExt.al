#pragma warning disable AL0432 // TODO RollingPlanning
tableextension 50164 "HISKVSPSAJob Forecast Header" extends "KVSPSAJob Forecast Header"
#pragma warning restore AL0432
{
    fields
    {
        field(50000; HISDegreeOfCompletion; Integer)
        {
            Caption = 'Degree of Completion (estimated)';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50001; "HISProject Phase"; Text[50])
        {
            Caption = 'Project Phase';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50002; "HISStatus Summary"; Text[250])
        {
            Caption = 'Status Summary';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50005; HISBudgetStatus; Enum HISStatusSignal)
        {
            Caption = 'Budget Status';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50006; HISAppointmentStatus; Enum HISStatusSignal)
        {
            Caption = 'Appointment Status';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50007; HISQualityStatus; Enum HISStatusSignal)
        {
            Caption = 'Quality Status';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50008; HISResourceStatus; Enum HISStatusSignal)
        {
            Caption = 'Resource Status';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50009; HISRiskStatus; Enum HISStatusSignal)
        {
            Caption = 'Risk Status';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50010; HISAcceptanceDate; Date)
        {
            Caption = 'Acceptance Date';
            Editable = false;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50600; HISJobResponsibilityCenter; Code[10])
        {
            Caption = 'Job Responsibility Center';
            DataClassification = CustomerContent;
            Editable = false;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50601; HISJobPersonResponsible; Code[20])
        {
            Caption = 'Job Person Responsible';
            DataClassification = CustomerContent;
            Editable = false;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }

        field(50603; HISJobPersonResponsibleSubst; Code[20])
        {
            Caption = 'Job Person Responsible Substitute';
            DataClassification = CustomerContent;
            Editable = false;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
    }
}
