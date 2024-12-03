page 50028 "HISEquipment Entry SubPage"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Equipment Entry SubPage';
    PageType = ListPart;
    InsertAllowed = false;
    SourceTable = "HISEquipment Check Entry";
    SourceTableView = sorting("Entry Date")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Equipment No."; Rec."Equipment No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    Editable = false;
                }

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
                field("Test Type"; Rec."Test Type")
                {
                    Editable = false;
                }
                field(Control50008; Rec."Test Result")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Open; Rec.Open)
                {
                    Editable = false;
                    trigger OnValidate()
                    begin

                        CurrPage.Update();
                    end;
                }
                field("Promised Test Date"; Rec."Promised Test Date") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Test Description"; Rec."Test Description")
                {
                    Editable = false;
                }
                field("Test Comment"; Rec."Test Comment") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field("Test Responsible Name"; Rec."Test Responsible Name")
                {
                    Editable = false;
                }
                field("Handover to Resource No."; Rec."Handover to Resource No.")
                {
                    Editable = false;
                }
                field("Handover to Resouce Name"; Rec."Handover to Resouce Name")
                {
                    Editable = false;
                }
                field(Responsible; Rec.Responsible)
                {
                    Visible = false;
                    Editable = false;
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                    Editable = false;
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
                        Rec.Validate("Test Result", Rec."Test Result"::Okay);
                        Rec.Modify();
                    end;
                }
                action("not passed")
                {
                    Caption = 'not passed';
                    Image = ClearLog;

                    trigger OnAction()
                    begin
                        Rec.Validate("Test Result", Rec."Test Result"::NotOkay);
                        Rec.Modify();
                    end;
                }
                action(omitted)
                {
                    Caption = 'omitted';
                    Image = Reject;

                    trigger OnAction()
                    begin
                        Rec.Validate("Test Result", Rec."Test Result"::NotApplicable);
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
