page 59103 "HISDMS Adv. Status Overview"
{
    ApplicationArea = All;
    Caption = 'DMS Advance Status Overview';
    PageType = List;
    SourceTable = "HISDMS Advance Status";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Company Name"; Rec."Company Name")
                {
                    ToolTip = ' ', Locked = true;
                    trigger OnDrillDown()
                    var
                        URL: Text;
                    begin
                        URL := GETURL(CLIENTTYPE::Current, Rec."Company Name", OBJECTTYPE::Page, Page::"Config. Packages");
                        URL := URL.Replace('http://hgsv0425:48900/', 'http://localhost:8080/');
                        HYPERLINK(URL);
                    end;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = ' ', Locked = true;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = ' ', Locked = true;
                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Error"; Rec.Error)
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Error Detail"; Rec."Error Detail")
                {
                    ToolTip = ' ', Locked = true;
                }
                field(Session; Rec.Session)
                {
                    ToolTip = ' ', Locked = true;
                    trigger OnAssistEdit()
                    begin
                        Message('Session active: ' + Format(IsSessionActive(Rec.Session)));
                    end;
                }
            }
        }
    }
}
