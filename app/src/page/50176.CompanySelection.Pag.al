page 50176 "HISCompany Selection"
{
    ApplicationArea = All;
    Caption = 'Company Selection';
    Editable = false;
    PageType = List;
    SourceTable = Company;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Company Name';
                    ToolTip = 'Specifies the name of the company.';
                }
                field("Display Name"; Rec."Display Name")
                {
                    ApplicationArea = All;
                    Caption = 'Display Name';
                    ToolTip = 'Specifies the display name of the company.';
                }
                field("Evaluation Company"; Rec."Evaluation Company")
                {
                    ApplicationArea = All;
                    Caption = 'Evaluation Company';
                    ToolTip = 'Specifies whether this is an evaluation company.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SelectAll)
            {
                ApplicationArea = All;
                Caption = 'Select All';
                Image = SelectEntries;
                ToolTip = 'Select all companies.';

                trigger OnAction()
                begin
                    CurrPage.SetSelectionFilter(Rec);
                    if Rec.FindSet() then
                        repeat
                            Rec.Mark(true);
                        until Rec.Next() = 0;
                    CurrPage.Update(false);
                end;
            }
            action(ClearSelection)
            {
                ApplicationArea = All;
                Caption = 'Clear Selection';
                Image = ClearFilter;
                ToolTip = 'Clear all selections.';

                trigger OnAction()
                begin
                    Rec.ClearMarks();
                    CurrPage.Update(false);
                end;
            }
        }
    }
}