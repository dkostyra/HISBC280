page 50064 HISGuarantors
{
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-09  HHX24   1596     FilePlan added
    // 000         2022-07-15  HHX24              Merged from NAV2016
    // 
    // 
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Guarantors';
    CardPageID = "Guarantor Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Guarantor;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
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
                field("E-Mail"; "E-Mail")
                {
                }
                field("Online Url"; "Online Url")
                {
                }
            }
        }
        area(factboxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS Visible TRUE';
                Visible = FilePlanActive;
            }
            systempart(Control50012; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        // Start KVS001
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // Stop KVS001
    end;

    trigger OnOpenPage()
    begin
        // Start KVS001
        FilePlanActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TableName), 2);
        // QueryActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TABLENAME,1);
        // Stopp KVS001
    end;

    var
        _ECM_: Integer;
        GeneralLib: Codeunit "ECM Management";
        FilePlanActive: Boolean;
        QueryActive: Boolean;
        ECMBridge: Codeunit ECMBridge;
}

