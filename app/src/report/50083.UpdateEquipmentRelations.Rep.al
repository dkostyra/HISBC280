report 50083 "HISUpdate Equipment Relations"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Update Equipment Relations';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Equipment; HISEquipment)
        {
            trigger OnAfterGetRecord()
            begin
                if (Equipment."Order No." <> '') and
                   (Equipment."Posted Purchase Invoice No." <> '')
                then
                    CurrReport.Skip();

                Equipment.UpdateReleations(Equipment."Equipment No.");
            end;
        }
    }

    labels { }
}
