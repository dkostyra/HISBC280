page 50046 HISTextLinesFactbox
{
    ApplicationArea = KVSPSABasic;
    AutoSplitKey = true;
    Caption = 'WBS Texts';
    PageType = CardPart;
    SourceTable = "KVSPSA Job Budget Line";

    layout
    {
        area(Content)
        {
            group(BeginningTexts)
            {
                Caption = 'Beginning Texts', Comment = 'Vortexte';
                field(BeginningText; BeginningText)
                {
                    ShowCaption = false;
                    ApplicationArea = All;
                    MultiLine = true;
                    ExtendedDatatype = RichContent;
                }
            }
            group(EndingTexts)
            {
                Caption = 'Ending Texts', Comment = 'Nachtexte';
                field(EdningText; EndingText)
                {
                    ShowCaption = false;
                    ApplicationArea = All;
                    MultiLine = true;
                    ExtendedDatatype = RichContent;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        PSPJobTextLine: Record "KVSPSAPSP Job Text Line";
    begin
        BeginningText := '';
        EndingText := '';

        if GetPSPJobTextLine(PSPJobTextLine, Enum::KVSKBATextPosition::"Previous Text") then
            showTexts(BeginningText, PSPJobTextLine);

        if GetPSPJobTextLine(PSPJobTextLine, Enum::KVSKBATextPosition::"After Text") then
            showTexts(EndingText, PSPJobTextLine);
    end;

    local procedure GetPSPJobTextLine(var PSPJobTextLine: Record "KVSPSAPSP Job Text Line"; Position: Enum KVSKBATextPosition): Boolean
    begin
        PSPJobTextLine.Reset();
        PSPJobTextLine.SetRange("Table Name", PSPJobTextLine."Table Name"::"PSA Job Budgetline");
        PSPJobTextLine.SetRange("Job No.", Rec."Job No.");
        PSPJobTextLine.SetRange("Job Budget Name", Rec."Job Budget Name");
        PSPJobTextLine.SetRange("Version No.", Rec."Version No.");
        PSPJobTextLine.SetRange("Table Line", Rec."PSP Line No.");
        PSPJobTextLine.SetRange("Budget Line No.", Rec."Line No.");
        PSPJobTextLine.SetRange(Position, Position);
        if PSPJobTextLine.FindSet() then
            exit(true)
        else
            exit(false);
    end;

    local procedure showTexts(var TextToShow: Text; PSPJobTextLine: Record "KVSPSAPSP Job Text Line")
    var
        PSPJobText: Text;
    begin
        repeat
            if TextToShow <> '' then
                TextToShow += '\';
            PSPJobText := PSPJobTextLine.GetBlobText();
            if PSPJobText <> '' then
                TextToShow += PSPJobText
            else
                TextToShow += PSPJobTextLine.Text;
        until PSPJobTextLine.Next() = 0;
    end;

    var
        BeginningText: Text;
        EndingText: Text;
}