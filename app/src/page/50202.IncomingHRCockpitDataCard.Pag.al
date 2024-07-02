page 50202 "Incoming HR Cockpit Data Card"
{
    ApplicationArea = All;
    Caption = 'Incoming HR Cockpit Data Card';
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Reports,General';
    SourceTable = HISSAPIncomingHRCockpitDataHdr;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Entry No."; Rec."Entry No.") { }
                field(Description; Rec.Description) { }
                field(Status; Rec.Status) { }
                field("Qty. Errors"; Rec."Qty. Errors") { }
                field("Created on/at"; Rec."Created on/at") { }
            }
            part(Control50006; "Incoming HR Cockpit Data Subf.")
            {
                SubPageLink = "Inc. G/L Data Header Entry No." = field("Entry No.");
                SubPageView = sorting("Inc. G/L Data Header Entry No.", "Line No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Incoming HR Data Error List")
            {
                Caption = 'Incoming HR Data Error List';
                Image = Log;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = page "HISIncoming HR Data Error List";
                RunPageLink = "Inc. HR Data Header Entry No." = field("Entry No.");
            }
        }
        area(Processing)
        {
            action(TransferHRData)
            {
                Caption = 'Transfer HR Data';
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingHRCockpitData: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    if Confirm(C_TrasferDataQst, false) then
                        SAPIncomingHRCockpitData.TransferData(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action(CheckHRData)
            {
                Caption = 'Check HR Data';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingHRCockpitData: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    SAPIncomingHRCockpitData.CheckHRData(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action(IgnoreErrorLog)
            {
                Caption = 'Ignore Error Log';
                Image = ClearLog;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SAPIncomingHRCockpitData: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    SAPIncomingHRCockpitData.IgnoreErrorLog(Rec);
                end;
            }
        }
    }

    var
        C_TrasferDataQst: Label 'Do you want to transfer the HR Data?';
}
