page 50110 "HISaWf To-Do Cockpit"
{
    ApplicationArea = All;
    Caption = 'aWf To-Do Cockpit';
    PageType = List;
    SourceTable = "aWF - To-do";
    SourceTableTemporary = true;
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("No."; Rec."No.") { }
                field("Date"; Rec.Date) { }
                field(Status; Rec.Status) { }
                field(Description; Rec.Description) { }
                field("Employee Code"; Rec."Employee Code") { }
                field(Priority; Rec.Priority) { }
                field(Comment; Rec.Comment) { }
                field("Contact Name"; Rec."Contact Name") { }
                field("Team Name"; Rec."Team Name") { }
                field("Employee Name"; Rec."Employee Name") { }
                field("Contact Company No."; Rec."Contact Company No.") { }
                field("Contact Company Name"; Rec."Contact Company Name") { }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(ControlAssignto)
            {
                Caption = 'Show Source';
                Gesture = LeftSwipe;
                Image = Delegate;
                Scope = Repeater;
                ToolTip = 'Shows the related source record.';

                trigger OnAction()
                var
                    WorkflowReferenceType: Record "aWF - Reference Type";
                    TodoManagement: Codeunit "aWF - To-do Management";
                    RecRef: RecordRef;
                    ToDoNoEditingAssign: Code[20];
                begin
                    ToDoNoEditingAssign := Rec."No.";
                    if Rec."To-do Type" = Rec."To-do Type"::"Follow-up" then
                        TodoManagement.ShowResubmissionURL2009(Rec)
                    else begin
                        RecRef.GetTable(Rec);
                        WorkflowReferenceType.EditingAssignTo(RecRef);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(ControlAssignto_Promoted; ControlAssignto)
                {
                }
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
        Rec.DeleteAll();
        if pCompName <> '' then
            Comp.SetFilter(Name, pCompName);
        if Comp.FindSet() then
            repeat
                lToDo.ChangeCompany(Comp.Name);
                if lToDo.FindSet() then
                    repeat
                        NextNo += 1;
                        Rec.Init();
                        Rec.TransferFields(lToDo);
                        Rec."No." := Format(NextNo);
                        Rec.Insert();
                    until lToDo.Next() = 0;
            until Comp.Next() = 0;
    end;
}
