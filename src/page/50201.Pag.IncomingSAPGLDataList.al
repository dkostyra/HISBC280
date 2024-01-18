page 50201 "HISIncoming SAP G/L Data List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     134         Created

    Caption = 'Incoming SAP G/L Data List';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,General';
    SourceTable = "SAP G/L Data Buffer";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction No."; "Transaction No.")
                {
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                }
                field("Qty. Errors"; "Qty. Errors")
                {
                }
                field(Status; Status)
                {
                }
                field("Accounting Unit"; "Accounting Unit")
                {
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("Fiscal Year"; "Fiscal Year")
                {
                }
                field("Fiscal Period"; "Fiscal Period")
                {
                }
                field("Accounting Period"; "Accounting Period")
                {
                }
                field("Cost Center"; "Cost Center")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                }
                field("Amount Base (LCY)"; "Amount Base (LCY)")
                {
                }
                field("Posting Description"; "Posting Description")
                {
                }
                field("Created on/at"; "Created on/at")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("SAP Incoming G/L Data Error Log")
            {
                Caption = 'SAP Incoming G/L Data Error Log';
                Image = Log;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "SAP Inc. G/L Data Error Log";
                RunPageLink = "G/L Data Transaction No." = FIELD ("Transaction No.");
            }
        }
        area(processing)
        {
            action("Transfer G/L Data")
            {
                ApplicationArea = All;
                Caption = 'Transfer G/L Data';
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "SAP Incoming G/L Data Mgt.";
                begin
                    SAPIncomingGLDataMgtLoc.TransferData(Rec."Transaction No.");
                    CurrPage.Update(false);
                end;
            }
            action(CheckCurrGLData)
            {
                Caption = 'Check G/L Data for current Transaction';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "SAP Incoming G/L Data Mgt.";
                begin
                    SAPIncomingGLDataMgtLoc.CheckGLData(Rec."Transaction No.");
                    CurrPage.Update(false);
                end;
            }
            action(CheckAllGLData)
            {
                Caption = 'Check G/L Data all Transactions';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "SAP Incoming G/L Data Mgt.";
                begin
                    Rec."Transaction No." := '';
                    SAPIncomingGLDataMgtLoc.CheckGLData(Rec."Transaction No.");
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
                    SAPIncomingGLDataMgtLoc: Codeunit "SAP Incoming G/L Data Mgt.";
                begin
                    // Start KVS001.LUDU
                    SAPIncomingGLDataMgtLoc.IgnoreErrorLog(Rec);
                    // Stop KVS001.LUDU
                end;
            }
        }
    }
}

