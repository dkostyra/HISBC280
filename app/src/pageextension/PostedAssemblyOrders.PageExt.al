pageextension 50104 "HISPosted Assembly Orders" extends "Posted Assembly Orders"
{
    actions
    {
        modify(Print)
        {
            Description = 'Prevents printing empty records.';

            trigger OnBeforeAction()
            var
                PostedAssemblyHeader: Record "Posted Assembly Header";
            begin
                CurrPage.SetSelectionFilter(PostedAssemblyHeader);
                if not PostedAssemblyHeader.FindFirst() then
                    Error('');
            end;
        }
    }
}
