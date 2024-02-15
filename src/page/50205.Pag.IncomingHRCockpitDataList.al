#pragma implicitwith disable
page 50205 "Incoming HR Cockpit Data List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131         Created
    //                         256         New Action "Ignore Error Log"

    Caption = 'Incoming HR Cockpit Data List';
    CardPageID = "Incoming HR Cockpit Data Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Incoming HR Cockpit Data Hdr.";

    layout
    {
        area(content)
        {
            repeater(Group)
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
        area(navigation)
        {
            action("Incoming HR Data Error List")
            {
                Caption = 'Incoming HR Data Error List';
                Image = Log;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "HISIncoming HR Data Error List";
                RunPageLink = "Inc. HR Data Header Entry No." = FIELD("Entry No.");
            }
        }
        area(processing)
        {
            action("Transfer HR Data")
            {
                ApplicationArea = All;
                Caption = 'Transfer HR Data';
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    IncomingHRCockpitDataLoc: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    // ToDo : Missing Fuction SAP Incoming HR Data: TransferData
                    //IncomingHRCockpitDataLoc.TransferData(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action("Ignore Error Log")
            {
                Caption = 'Ignore Error Log';
                Image = ClearLog;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingHRCockpitDataLoc: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    // Start KVS001.LUDU
                    // ToDo : Missing Fuction SAP Incoming HR Data: IgnoreErrorLog
                    //SAPIncomingHRCockpitDataLoc.IgnoreErrorLog(Rec);
                    // Stop KVS001.LUDU
                end;
            }
        }
    }
}

#pragma implicitwith restore

