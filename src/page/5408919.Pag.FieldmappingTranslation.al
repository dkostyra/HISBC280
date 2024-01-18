page 5408919 "HISFieldmapping Translation"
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

    Caption = 'Fieldmapping Translation';
    PageType = List;
    SourceTable = "Fieldmapping Translation";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Fieldmapping No."; "Fieldmapping No.")
                {
                    Visible = FieldmappingNoVisible;
                }
                field("Language Code"; "Language Code")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        CurrPage.LookupMode := true;
    end;

    trigger OnOpenPage()
    begin
        if GetFilters = '' then
            FieldmappingNoVisible := true;
    end;

    var
        [InDataSet]
        FieldmappingNoVisible: Boolean;
}

