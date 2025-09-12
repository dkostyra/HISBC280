reportextension 50014 HISKVSKBAReminder extends KVSKBAReminder
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetPrintReminderLevel(PrintReminderLevel);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(PrintReminderLevelField; PrintReminderLevel)
                {
                    ApplicationArea = All;
                    Caption = 'Print reminder level on reminder lines', Comment = 'Mahnstufe in Zeilen andrucken';
                    ToolTip = ' ', Locked = true;
                }
            }
        }
    }

    trigger OnPostReport()
    begin
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintReminderLevel: Boolean;
}