pageextension 50103 HISPostedAssemblyOrder extends "Posted Assembly Order"
{
    layout
    {
        addafter(Lines)
        {
            part(HISAssemblySpareParts; HISPostedAssemblySpareParts)
            {
                ApplicationArea = All;
                Caption = 'Assembly Spare Parts';
                ShowFilter = false;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.", Type, "Line No.")
                              order(ascending)
                              where(Type = const(HISAssemblySparePartType::SparePart));
            }
            part(HISAssemblyPackage; HISPostedAssemblyPacking)
            {
                ApplicationArea = All;
                Caption = 'Assembly Package';
                ShowFilter = false;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.", Type, "Line No.")
                              order(ascending)
                              where(Type = const(Coverage));
            }
        }
    }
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
