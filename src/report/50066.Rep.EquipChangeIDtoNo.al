report 50066 "HISEquip_Change_IDtoNo"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Equipment; HISEquipment)
        {
            DataItemTableView = SORTING(ID);
            RequestFilterFields = ID;
            dataitem("Equipment Check Entry"; "HISEquipment Check Entry")
            {
                DataItemLink = ID = FIELD(ID);

                trigger OnAfterGetRecord()
                begin
                    "Equipment Check Entry"."Equipment No." := Format("Equipment Check Entry".ID);
                    "Equipment Check Entry".Modify;
                end;
            }
            dataitem("Equipment Spare Part"; "HISEquipment Spare Part")
            {
                DataItemLink = "Equipment No." = FIELD(ID);

                trigger OnAfterGetRecord()
                begin
                    "Equipment Spare Part"."No." := Format("Equipment Spare Part"."Equipment No.");
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Equipment."Equipment No." := Format(Equipment.ID);
                Equipment."Belongs to Equipment No." := Format(Equipment."Main Equipment No.");
                Equipment.Modify;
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

