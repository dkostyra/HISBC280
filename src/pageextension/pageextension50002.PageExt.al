pageextension 50002 HISpageextension50002 extends "Shipment Methods"
{
    // #1..11
    // 
    // 
    // 
    // HIS.DAKO  2023-09-06  New Field "Do not print Shipping Address"
    layout
    {
        addafter(Description)
        {
            field("HISDo not print Shipping Address"; "Do not print Shipping Address")
            {
            }
        }
    }
}

