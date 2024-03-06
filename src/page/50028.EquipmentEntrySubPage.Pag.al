#pragma implicitwith disable
page 50028 "HISEquipment Entry SubPage"
{
    ApplicationArea = All;
    Caption = 'Equipment Entry SubPage';
    PageType = ListPart;
    SourceTable = "HISEquipment Check Entry";
    SourceTableView = sorting("Entry Date")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Equipment No."; Rec."Equipment No.") { }
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Entry Type"; Rec."Entry Type") { }
                field("Entry Date"; Rec."Entry Date")
                {
                    Visible = false;
                }
                field("Date"; Rec.Date)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Test Type"; Rec."Test Type") { }
                field(Control50008; Rec."Test Result")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Open; Rec.Open)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Promised Test Date"; Rec."Promised Test Date") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Test Description"; Rec."Test Description") { }
                field("Test Comment"; Rec."Test Comment") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field("Test Responsible Name"; Rec."Test Responsible Name") { }
                field("Handover to Resource No."; Rec."Handover to Resource No.") { }
                field("Handover to Resouce Name"; Rec."Handover to Resouce Name") { }
                field(Responsible; Rec.Responsible)
                {
                    Visible = false;
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Visible = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Test)
            {
                Caption = 'Test';
                action("Calculate next Test")
                {
                    Caption = 'Calculate next Test';
                    Image = NewToDo;

                    trigger OnAction()
                    begin
                        Rec.CreateNewTestEntry();
                    end;
                }
            }
            group("Test Result")
            {
                Caption = 'Test Result';
                Image = Confirm;
                action(passed)
                {
                    Caption = 'passed';
                    Image = Approve;

                    trigger OnAction()
                    begin
                        Rec.Validate("Test Result", Rec."Test Result"::okay);
                        Rec.Modify();
                    end;
                }
                action("not passed")
                {
                    Caption = 'not passed';
                    Image = ClearLog;

                    trigger OnAction()
                    begin
                        Rec.Validate("Test Result", Rec."Test Result"::"not okay");
                        Rec.Modify();
                    end;
                }
                action(omitted)
                {
                    Caption = 'omitted';
                    Image = Reject;

                    trigger OnAction()
                    begin
                        Rec.Validate("Test Result", Rec."Test Result"::"not applicable");
                        Rec.Modify();
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Entry Date" := Today;
        Rec.Date := Today;
    end;
}

#pragma implicitwith restore
