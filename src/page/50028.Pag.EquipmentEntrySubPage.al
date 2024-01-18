page 50028 "HISEquipment Entry SubPage"
{
    Caption = 'Equipment Entry SubPage';
    PageType = ListPart;
    SourceTable = "Equipment Check Entry";
    SourceTableView = SORTING ("Entry Date")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Equipment No."; "Equipment No.")
                {
                }
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Entry Date"; "Entry Date")
                {
                    Visible = false;
                }
                field("Date"; Date)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Test Type"; "Test Type")
                {
                }
                field(Control50008; "Test Result")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Open; Open)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Promised Test Date"; "Promised Test Date")
                {
                }
                field("Internal Test"; "Internal Test")
                {
                }
                field("Test Description"; "Test Description")
                {
                }
                field("Test Comment"; "Test Comment")
                {
                }
                field("Test Responsibility"; "Test Responsibility")
                {
                }
                field("Test Responsible Name"; "Test Responsible Name")
                {
                }
                field("Handover to Resource No."; "Handover to Resource No.")
                {
                }
                field("Handover to Resouce Name"; "Handover to Resouce Name")
                {
                }
                field(Responsible; Responsible)
                {
                    Visible = false;
                }
                field("Responsible Name"; "Responsible Name")
                {
                    Visible = false;
                }
                field("User ID"; "User ID")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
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
                        Rec.CreateNewTestEntry;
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
                        Validate("Test Result", "Test Result"::okay);
                        Modify;
                    end;
                }
                action("not passed")
                {
                    Caption = 'not passed';
                    Image = ClearLog;

                    trigger OnAction()
                    begin
                        Validate("Test Result", "Test Result"::"not okay");
                        Modify;
                    end;
                }
                action(omitted)
                {
                    Caption = 'omitted';
                    Image = Reject;

                    trigger OnAction()
                    begin
                        Validate("Test Result", "Test Result"::"not applicable");
                        Modify;
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Entry Date" := Today;
        Date := Today;
    end;
}

