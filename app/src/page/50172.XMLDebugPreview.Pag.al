page 50172 "HISXMLDebugPreview"
{
    Caption = 'XML Preview', Comment = 'XML Vorschau';
    PageType = StandardDialog;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            field(XMLContent; XMLContent)
            {
                ApplicationArea = All;
                Caption = 'XML Content', Comment = 'XML Inhalt';
                MultiLine = true;
                Editable = false;
                ShowCaption = false;
            }
        }
    }

    procedure SetXMLContent(Content: Text)
    begin
        XMLContent := Content;
    end;

    var
        XMLContent: Text;
}
