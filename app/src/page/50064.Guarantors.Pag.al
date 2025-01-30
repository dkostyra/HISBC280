page 50064 HISGuarantors
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Guarantors';
    CardPageId = "HISGuarantor Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = HISGuarantor;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("No."; Rec."No.") { }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("E-Mail"; Rec."E-Mail") { }
                field("Online Url"; Rec."Online Url") { }
            }
        }
        area(FactBoxes)
        {
            // ToDo KVS ECM File Plan Integration

            systempart(Notes; Notes) { }
        }
    }
}
