pageextension 50631 HISpageextension50631 extends "OPP Customer List"
{
    // #1..9
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     1594         Rename 2 Actions, to be compatible to PSA Page Extension
    actions
    {
        modify(ShipToAddresses)
        {

            //Unsupported feature: Property Modification (Name) on "ShipToAddresses(Action 5157863)".

            Description = 'KVS: Use Old Name, for compatiblity Issues';
        }
        modify(BlanketOrders)
        {

            //Unsupported feature: Property Modification (Name) on "BlanketOrders(Action 5157868)".

            Description = 'KVS Use Old Actionname for Compatibility Issues';
        }
    }
}

