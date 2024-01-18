page 50401 "Post. Job Shipment Pallet Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     932          Created

    AutoSplitKey = true;
    Caption = 'Post. Job Shipment Pallet Line';
    DelayedInsert = true;
    Editable = false;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = CardPart;
    SourceTable = "Post. Job Shipment Pallet Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Position; Position)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field(Measures; Measures)
                {
                }
                field(Weight; Weight)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

