pageextension 50218 HISpageextension50218 extends "Posted Job Shipment Subform"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     932          Insert fields "Net Weight","Gross Weight","Unit Cost (LCY)","Total Cost (LCY)","Direct Unit Cost (LCY)"
    //                         1049         Insert field "Total Gross Weight"
    layout
    {
        addafter("To-Do No.")
        {
            field("HISNet Weight"; "Net Weight")
            {
                Description = 'KVS New';
            }
            field("HISGross Weight"; "Gross Weight")
            {
                Description = 'KVS New';
            }
            field("HISTotal Gross Weight"; "Total Gross Weight")
            {
                Description = 'KVS New';
            }
            field("HISUnit Cost (LCY)"; "Unit Cost (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISTotal Cost (LCY)"; "Total Cost (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISDirect Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
            {
                Description = 'KVS New';
            }
        }
    }
}

