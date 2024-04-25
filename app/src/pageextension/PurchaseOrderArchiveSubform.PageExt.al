pageextension 50119 "HISPurchaseOrderArchiveSubform" extends "Purchase Order Archive Subform"
{
    actions
    {
        addafter("Co&mments")
        {
            action("HISEquipment Card")
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                begin
                    Equipment.InsertFromArchPurchOrder(Rec);
                end;
            }
        }
    }
}
