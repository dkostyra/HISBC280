pageextension 50119 HISpageextension50119 extends "Purchase Order Archive Subform"
{
    // #1..48
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            New Action "Create Equiment Card"
    actions
    {
        addafter("Order C&onfirmations")
        {
            action("HISEquipment Card")
            {
                Caption = 'Equipment Card';
                Description = 'HIS New';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                begin
                    // HIS215.DAKO++
                    Equipment.InsertFromArchPurchOrder(Rec);
                    // HIS215.DAKO--
                end;
            }
        }
    }
}

