tableextension 50066 HISJobPlanningLine extends "Job Planning Line"
{
    fields
    {
        field(50005; HISLost; Boolean)
        {

            Caption = 'Lost';
            DataClassification = CustomerContent;
            Editable = false;
        }

    }
}
