page 50122 HISPSPCheck
{
    ApplicationArea = All;
    Caption = 'PSPCheck';
    PageType = List;
    SourceTable = KVSPSAJobPSPHeader;
    UsageCategory = ReportsAndAnalysis;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job No."; Rec."Job No.")
                {
                }
                field("Version No."; Rec."Version No.")
                {
                }
                field("Description (Job)"; Rec."Description (Job)")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Active; Rec.Active)
                {
                }
                field("Origin Budget"; Rec."Origin Budget")
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(HISCheckPSPSums)
            {
                Image = Check;
                ApplicationArea = All;
                Caption = 'Check PSP Sums';
                trigger OnAction()
                var
                    ConfirmLabel: label 'Do you want to check totals for all PSP Records?', comment = 'Möchten Sie die Von-Bis-Summenprüfung für alle PSP Datensätze durchführen?';
                begin
                    if confirm(ConfirmLabel, true) then
                        CheckAllPSP()
                    else
                        CheckCurrentPSP();
                end;

            }
            action(HISShowPSP)
            {
                image = Navigate;
                ApplicationArea = all;
                Caption = 'Show PSP';
                trigger OnAction()

                begin
                    page.RunModal(5026270, Rec);
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        f: Dialog;
        DialogLabel: Label 'Checking PSP...', comment = 'PSP werden geprüft...';
    begin
        f.Open(DialogLabel);
        CheckAllPSP();
        f.Close();
    end;

    local procedure CheckCurrentPSP()
    var
        PSPLine: Record KVSPSAJobPSPLine;
        NoOfBegins: Integer;
        NoOfEnds: Integer;
        MessageLabel: label 'No of Begin Totals: %1, No. of End Totals: %2';
        OKMessageLabel: label 'No Problems detected.';

    begin

        NoOfBegins := GetNoOfLines(GlobalPSP, PSPLine.Type::"Begin-Total");
        NoOfEnds := GetNoOfLines(GlobalPSP, PSPLine.Type::"End-Total");
        if NoOfBegins <> NoOfEnds then
            Message(MessageLabel, NoOfBegins, NoOfEnds)
        else
            Message(OKMessageLabel);
    end;
    /*
        local procedure SetPSP(PSPHeader: record KVSPSAJobPSPHeader);
        begin
            GlobalPSP := PSPHeader;
        end;
    */
    local procedure CheckAllPSP()
    var
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        NoOfBegins: Integer;
        NoOfEnds: Integer;
    begin
        PSPHeader.Findset();
        repeat
            NoOfBegins := GetNoOfLines(PSPHeader, PSPLine.Type::"Begin-Total");
            NoOfEnds := GetNoOfLines(PSPHeader, PSPLine.Type::"End-Total");
            if NoOfBegins <> NoOfEnds then
                PSPHeader.Mark(true);
        until PSPHeader.Next() = 0;
        PSPHeader.MarkedOnly(true);
        //Page.RunModal(50122, PSPHeader);
    end;

    local procedure GetNoOfLines(PSPHeader: Record KVSPSAJobPSPHeader; PSPLineType: Option " ","Work Package",Heading,"Begin-Total","End-Total","Heading-Sum",Block): Integer;
    var
        PSPLine: Record KVSPSAJobPSPLine;
    begin
        PSPLine.SETRANGE("Job No.", PSPHeader."Job No.");
        PSPLine.SetRange("Job Budget Name", PSPHeader."Job Budget Name");
        PSPLine.SetRange("Version No.", PSPHeader."Version No.");
        PSPLine.SetRange(Type, PSPLineType);
        Exit(PSPLine.Count);
    end;

    var
        GlobalPSP: Record KVSPSAJobPSPHeader;
}
