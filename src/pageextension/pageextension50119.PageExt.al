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
        addafter("Co&mments")
        {
            action("HISEquipment Card")
            {
                Caption = 'Equipment Card';
                Description = 'HIS New';
                Image = MaintenanceRegistrations;
                ApplicationArea = All;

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

