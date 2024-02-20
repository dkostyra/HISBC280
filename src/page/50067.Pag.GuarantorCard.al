#pragma implicitwith disable
page 50067 "HISGuarantor Card"
{
    ApplicationArea = All;
    Caption = 'Guarantor Card';
    PageType = Card;
    SourceTable = HISGuarantor;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("Online Url"; Rec."Online Url") { }
                field("E-Mail"; Rec."E-Mail") { }
            }
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'Hitlist';
            //     Visible = QueryActive;
            // }
        }
        area(FactBoxes)
        {
            // ToDo :ECM File Plan Integration
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'KVS Visible TRUE';
            //     Visible = true;
            // }
            systempart(Control50014; Links)
            {
                Visible = false;
            }
            systempart(Control50013; Notes)
            {
            }
        }
    }
}

#pragma implicitwith restore
