page 50201 "HISIncoming SAP G/L Data List"
{
    ApplicationArea = All;
    Caption = 'Incoming SAP G/L Data List';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HISSAP G/L Data Buffer";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Transaction No."; Rec."Transaction No.") { }
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                }
                field("Qty. Errors"; Rec."Qty. Errors") { }
                field(Status; Rec.Status) { }
                field("Accounting Unit"; Rec."Accounting Unit")
                {
                    Editable = false;
                }
                field("Document Date"; Rec."Document Date") { }
                field("Posting Date"; Rec."Posting Date") { }
                field("G/L Account"; Rec."G/L Account") { }
                field("Fiscal Year"; Rec."Fiscal Year") { }
                field("Fiscal Period"; Rec."Fiscal Period") { }
                field("Accounting Period"; Rec."Accounting Period") { }
                field("Cost Center"; Rec."Cost Center") { }
                field("Currency Code"; Rec."Currency Code") { }
                field("Amount (LCY)"; Rec."Amount (LCY)") { }
                field("Amount Base (LCY)"; Rec."Amount Base (LCY)") { }
                field("Posting Description"; Rec."Posting Description") { }
                field("Created on/at"; Rec."Created on/at") { }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(SAPIncomingGLDataErrorLog)
            {
                Caption = 'SAP Incoming G/L Data Error Log';
                Image = Log;
                RunObject = page "HISSAP Inc. G/L Data Error Log";
                RunPageLink = "G/L Data Transaction No." = field("Transaction No.");
            }
        }
        area(Processing)
        {
            action(TransferGLData)
            {
                Caption = 'Transfer G/L Data';
                Image = TransferToLines;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "HISSAP Incoming G/L Data Mgt.";
                begin
                    SAPIncomingGLDataMgtLoc.TransferData(Rec."Transaction No.");
                    CurrPage.Update(false);
                end;
            }
            action(CheckCurrGLData)
            {
                Caption = 'Check G/L Data for current Transaction';
                Image = CheckList;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "HISSAP Incoming G/L Data Mgt.";
                begin
                    SAPIncomingGLDataMgtLoc.CheckGLData(Rec."Transaction No.");
                    CurrPage.Update(false);
                end;
            }
            action(CheckAllGLData)
            {
                Caption = 'Check G/L Data all Transactions';
                Image = CheckList;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "HISSAP Incoming G/L Data Mgt.";
                begin
                    Rec."Transaction No." := '';
                    SAPIncomingGLDataMgtLoc.CheckGLData(Rec."Transaction No.");
                    CurrPage.Update(false);
                end;
            }
            action(IgnoreErrorLog)
            {
                Caption = 'Ignore Error Log';
                Image = ClearLog;

                trigger OnAction()
                var
                    SAPIncomingGLDataMgtLoc: Codeunit "HISSAP Incoming G/L Data Mgt.";
                begin
                    SAPIncomingGLDataMgtLoc.IgnoreErrorLog(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref(TransferGLData_Promoted; TransferGLData) { }
                actionref(CheckCurrGLData_Promoted; CheckCurrGLData) { }
                actionref(CheckAllGLData_Promoted; CheckAllGLData) { }
                actionref(IgnoreErrorLog_Promoted; IgnoreErrorLog) { }
            }
            group(Category_Category4)
            {
                Caption = 'General', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(SAPIncomingGLDataErrorLog_Promoted; SAPIncomingGLDataErrorLog) { }
            }
        }
    }
}
