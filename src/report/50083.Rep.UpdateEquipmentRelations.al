report 50083 "HISUpdate Equipment Relations"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/UpdateEquipmentRelations.rdlc';

    dataset
    {
        dataitem(Equipment; HISEquipment)
        {

            trigger OnAfterGetRecord()
            begin
                if (Equipment."Order No." <> '') and
                   (Equipment."Posted Purchase Invoice No." <> '')
                then
                    CurrReport.Skip;

                Equipment.UpdateReleations(Equipment."Equipment No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

