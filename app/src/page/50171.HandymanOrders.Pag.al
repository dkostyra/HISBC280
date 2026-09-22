page 50171 "HISHandyman Orders"
{
    ApplicationArea = All;
    Caption = 'Handyman Orders', Comment = 'Zugehörige Handyman-Aufträge';
    PageType = List;
    SourceTable = "GSG Inbound Order Header";
    Editable = false;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(OrderNo; Rec.OrderNo) { ApplicationArea = All; }
                field(OrderType; Rec.OrderType) { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field(MainOrder; Rec.MainOrder) { ApplicationArea = All; }
                field(Requsition; Rec.Requsition) { ApplicationArea = All; }
            }
        }
    }
}
