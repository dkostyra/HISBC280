page 5408921 "HISDynamic selection"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...

    Caption = 'Dynamic Selection';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Standard Text";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = ACTION::LookupOK then
            LookupOKOnPush;
    end;

    var
        "Filter": Text[50];
        Text0001: Label 'You can not choose so much options.';

    local procedure LookupOKOnPush()
    begin
        CurrPage.SetSelectionFilter(Rec);
        if FindSet then begin
            repeat
                Filter += Code + '|';
                if StrLen(Filter) - 1 > MaxStrLen(Description) then
                    Error(Text0001);
            until Next = 0;
            Description := CopyStr(Filter, 1, StrLen(Filter) - 1);
        end else
            Description := '';
        Modify;
    end;
}

