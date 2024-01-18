page 50110 "HISaWf To-Do Cockpit"
{
    PageType = List;
    SourceTable = "aWF - To-do";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field("Date"; Date)
                {
                }
                field(Status; Status)
                {
                }
                field(Description; Description)
                {
                }
                field("Employee Code"; "Employee Code")
                {
                }
                field(Priority; Priority)
                {
                }
                field(Comment; Comment)
                {
                }
                field("Contact Name"; "Contact Name")
                {
                }
                field("Team Name"; "Team Name")
                {
                }
                field("Employee Name"; "Employee Name")
                {
                }
                field("Contact Company No."; "Contact Company No.")
                {
                }
                field("Contact Company Name"; "Contact Company Name")
                {
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(ControlAssignto)
            {
                Caption = '&Show Source';
                Gesture = LeftSwipe;
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Scope = Repeater;
                ToolTip = 'Shows the related source record.';

                trigger OnAction()
                var
                    WorkflowReferenceType: Record "aWF - Reference Type";
                    Workflow: Record "aWF - Workflow";
                    TodoManagement: Codeunit "aWF - To-do Management";
                    RecRef: RecordRef;
                    ToDoNoEditingAssign: Code[20];
                begin
                    ToDoNoEditingAssign := "No.";
                    if "To-do Type" = "To-do Type"::"Follow-up" then begin
                        TodoManagement.ShowResubmissionURL2009(Rec);
                    end else begin
                        RecRef.GetTable(Rec);
                        WorkflowReferenceType.EditingAssignTo(RecRef);
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        GetToDo('');
    end;

    local procedure GetToDo(pCompName: Text[100])
    var
        lToDo: Record "aWF - To-do";
        Comp: Record Company;
        NextNo: Integer;
    begin
        NextNo := 0;
        DeleteAll;
        if pCompName <> '' then
            Comp.SetFilter(Name, pCompName);
        if Comp.FindSet then
            repeat
                lToDo.ChangeCompany(Comp.Name);
                if lToDo.FindSet then
                    repeat
                        NextNo += 1;
                        Init;
                        TransferFields(lToDo);
                        "No." := Format(NextNo);
                        Insert;
                    until lToDo.Next = 0;
            until Comp.Next = 0;
    end;
}

