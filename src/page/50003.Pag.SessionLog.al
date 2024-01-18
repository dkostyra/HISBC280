page 50003 "HISSession Log"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Session Log';
    Editable = false;
    PageType = List;
    SourceTable = "Active Session Log";
    SourceTableView = SORTING (Company, Date)
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Identation;
                IndentationControls = Company;
                ShowAsTree = true;
                field(Company; Company)
                {
                }
                field("Company Code"; "Company Code")
                {
                }
                field("No. Limited User"; "No. Limited User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("No. Full User"; "No. Full User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("Date"; Date)
                {
                }
                field("Time"; Time)
                {
                }
                field("Avg. Limited User"; "Avg. Limited User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("Avg. Full User"; "Avg. Full User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("Max. Limited User"; "Max. Limited User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("Max Full User"; "Max Full User")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
            }
        }
        area(factboxes)
        {
            chartpart(SESSIONLOG; SESSIONLOG)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Get recent sessions")
            {
                Caption = 'Get recent sessions';
                Image = RefreshLines;
                Promoted = true;
                RunObject = Report SessionCounter;
            }
        }
    }

    local procedure CalcAverageSessions(pDate: Date; pCompany: Text[10]; var pFullUser: Integer; var pLimUser: Integer)
    var
        iSessionLog: Record "Active Session Log";
    begin
        iSessionLog.SetCurrentKey(Company, Date);
        iSessionLog.SetRange(Date, pDate);
        iSessionLog.SetRange(Company, pCompany);
        iSessionLog.CalcSums("No. Full User", "No. Limited User");
        if iSessionLog."No. Full User" <> 0 then
            pFullUser := Round(iSessionLog."No. Full User" / iSessionLog.Count, 1);
        if iSessionLog."No. Limited User" <> 0 then
            pLimUser := Round(iSessionLog."No. Limited User" / iSessionLog.Count, 1);
    end;
}

