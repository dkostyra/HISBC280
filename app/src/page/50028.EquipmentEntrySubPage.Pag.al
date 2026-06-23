// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-23  AnMa    200189127   Zuweisung des Inventars auf Räume

page 50028 "HISEquipment Entry SubPage"
{
    ApplicationArea = All;
    Caption = 'Equipment Entry SubPage';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "HISEquipment Check Entry";
    SourceTableView = sorting("Entry Date")
                      order(ascending);
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Equipment No."; Rec."Equipment No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    Editable = false;
                    Visible = false;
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
                //START HIS Ticket#200189127
                field("Location Code"; Rec."Location Code")
                {
                    Visible = false;
                }
                //STOP HIS Ticket#200189127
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
                    Editable = false;
                    Visible = false;
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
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
                action(CalculateNextTest)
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
                action(NotPassed)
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
