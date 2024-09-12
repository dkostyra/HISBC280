page 50205 "Incoming HR Cockpit Data List"
{
    ApplicationArea = All;
    Caption = 'Incoming HR Cockpit Data List';
    CardPageId = "Incoming HR Cockpit Data Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = HISSAPIncomingHRCockpitDataHdr;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Entry No."; Rec."Entry No.") { }
                field(Description; Rec.Description) { }
                field(Status; Rec.Status) { }
                field("Qty. Errors"; Rec."Qty. Errors") { }
                field("Created on/at"; Rec."Created on/at") { }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(IncomingHRDataErrorList)
            {
                Caption = 'Incoming HR Data Error List';
                Image = Log;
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

                trigger OnAction()
                var
                    SAPIncomingHRCockpitData: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    SAPIncomingHRCockpitData.TransferData(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action(IgnoreErrorLog)
            {
                Caption = 'Ignore Error Log';
                Image = ClearLog;

                trigger OnAction()
                var
                    SAPIncomingHRCockpitData: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    SAPIncomingHRCockpitData.IgnoreErrorLog(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(TransferHRData_Promoted; TransferHRData)
                {
                }
                actionref(IgnoreErrorLog_Promoted; IgnoreErrorLog)
                {
                }
                actionref(IncomingHRDataErrorList_Promoted; IncomingHRDataErrorList)
                {
                }
            }
        }
    }
}
