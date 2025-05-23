pageextension 50192 HISaWFToDoGroupSubform extends "aWF - To-do Grp. X. View Subf"
{
    layout
    {
        modify(Code)
        {
            AssistEdit = true;
            trigger OnAssistEdit()
            var
                aWFToDoGroup: Record "aWF - To-do Group";
                aWFToDoGroupCard: Page "aWF - To-do Group Card";

            begin
                if aWFToDoGroup.Get(rec.Code) then begin
                    aWFToDoGroupCard.SetRecord(aWFToDoGroup);
                    aWFToDoGroupCard.RunModal();
                end;
            end;
        }
    }
}
