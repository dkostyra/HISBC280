page 50067 "HISGuarantor Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-09  HHX24   1596     FilePlan added
    // 002         2022-02-18  HHX24   1596_01    QueryPart added
    // 
    // 000         2022-07-14  HHX24              Merged from NAV2016
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Guarantor Card';
    PageType = Card;
    SourceTable = Guarantor;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field(Name; Name)
                {
                }
                field("Insurance No."; "Insurance No.")
                {
                }
                field("Credit Line"; "Credit Line")
                {
                }
                field("Possible Types of Guarantee"; "Possible Types of Guarantee")
                {
                }
                field(Conditions; Conditions)
                {
                }
                field("Request by"; "Request by")
                {
                }
                field("Online Url"; "Online Url")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'Hitlist';
                Visible = QueryActive;
            }
        }
        area(factboxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS Visible TRUE';
                Visible = true;
            }
            systempart(Control50014; Links)
            {
                Visible = false;
            }
            systempart(Control50013; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        // Start KVS002
        if QueryActive then
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
        // Stop KVS002
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // Start KVS002
        if QueryActive then begin
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
            CurrPage.QueryPart.PAGE.QueryAction;
        end;
        // Stop KVS002
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        Next(Steps);
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // Start KVS002
        if QueryActive then begin
            CurrPage.QueryPart.PAGE.InitECMBridge(TableName, GetPosition(false), 0, CurrPage.ObjectId);
            CurrPage.QueryPart.PAGE.QueryAction();
        end;
        // Stop KVS002
        exit(Steps);
    end;

    trigger OnOpenPage()
    var
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Guarantor, 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::Guarantor, 1);
    end;

    var
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
}

