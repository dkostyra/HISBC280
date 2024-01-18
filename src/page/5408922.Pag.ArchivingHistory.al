page 5408922 "HISArchiving History"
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

    Caption = 'Archiving History';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Archive History";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Table ID"; "Table ID")
                {
                    Visible = "Table IDVisible";
                }
                field("Record Position"; "Record Position")
                {
                    Visible = "Record PositionVisible";
                }
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field(UID; UID)
                {
                }
                field("Archiving Date"; "Archiving Date")
                {
                }
                field("Archiving Time"; "Archiving Time")
                {
                }
                field(Type; Type)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Success; Success)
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
        "Record PositionVisible" := true;
        "Table IDVisible" := true;
    end;

    trigger OnOpenPage()
    begin
        if GetFilters = '' then begin
            "Table IDVisible" := true;
            "Record PositionVisible" := true;
        end else begin
            "Table IDVisible" := false;
            "Record PositionVisible" := false;
        end;
    end;

    var
        SaperionBridge: Codeunit ECMBridge;
        [InDataSet]
        "Table IDVisible": Boolean;
        [InDataSet]
        "Record PositionVisible": Boolean;
}

