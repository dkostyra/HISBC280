pageextension 50216 HISKVSPSAJobShipmentSubform extends "KVSPSAJob Shipment Subform"
{
    layout
    {
        addlast(RepeaterControl)
        {
            field(HISStepDescription; Rec.HISStepDescription)
            {
                ApplicationArea = All;
            }
            field("HISNet Weight"; Rec."Net Weight")
            {
                ApplicationArea = All;
            }
            field("HISGross Weight"; Rec."Gross Weight")
            {
                ApplicationArea = All;
            }
            field("HISTotal Gross Weight"; Rec."HISTotal Gross Weight")
            {
                ApplicationArea = All;
            }
            field("HISUnit Cost (LCY)"; Rec."Unit Cost (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISTotal Cost (LCY)"; Rec."Total Cost (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISDirect Unit Cost (LCY)"; Rec."Direct Unit Cost (LCY)")
            {
                ApplicationArea = All;
            }
        }
    }
}
