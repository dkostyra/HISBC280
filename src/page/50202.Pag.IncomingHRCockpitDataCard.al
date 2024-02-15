#pragma implicitwith disable
page 50202 "Incoming HR Cockpit Data Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131          Created
    //                         256          New Action "Ignore Error Log"

    Caption = 'Incoming HR Cockpit Data Card';
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Reports,General';
    SourceTable = "Incoming HR Cockpit Data Hdr.";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Entry No."; Rec."Entry No.") { }
                field(Description; Rec.Description) { }
                field(Status; Rec.Status) { }
                field("Qty. Errors"; Rec."Qty. Errors") { }
                field("Created on/at"; Rec."Created on/at") { }
            }
            part(Control50006; "Incoming HR Cockpit Data Subf.")
            {
                SubPageLink = "Inc. G/L Data Header Entry No." = FIELD("Entry No.");
                SubPageView = SORTING("Inc. G/L Data Header Entry No.", "Line No.");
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
                PromotedCategory = Category4;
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
                    if Confirm(C_TrasferDataQst, false) then begin
                        // ToDo : Missing Fuction SAP Incoming HR Data: TransferData
                        //IncomingHRCockpitDataLoc.TransferData(Rec."Entry No.");
                        CurrPage.Update(false);
                    end;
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
                    SAPIncomingHRCockpitDataLoc: Codeunit "SAP Incoming HR Cockpit Data";
                begin
                    // ToDo : Missing Fuction SAP Incoming HR Data: CheckHRData
                    //SAPIncomingHRCockpitDataLoc.CheckHRData(Rec."Entry No.");
                    CurrPage.Update(false);
                end;
            }
            action("Ignore Error Log")
            {
                Caption = 'Ignore Error Log';
                Image = ClearLog;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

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

    var
        C_TrasferDataQst: Label 'Do you want to transfer the HR Data?';
}

#pragma implicitwith restore

