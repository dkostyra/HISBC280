#pragma implicitwith disable
pageextension 50216 "HISKVSPSAJob Shipment Subform" extends "KVSPSAJob Shipment Subform"
{
    // #1..39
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
            field("HISNet Weight"; Rec."Net Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISGross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotal Gross Weight"; Rec."HISTotal Gross Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUnit Cost (LCY)"; Rec."Unit Cost (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotal Cost (LCY)"; Rec."Total Cost (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISDirect Unit Cost (LCY)"; Rec."Direct Unit Cost (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
