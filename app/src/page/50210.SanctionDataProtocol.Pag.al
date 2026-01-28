// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-22  AnMa    200174764   Process revisions and new features (Save Request to Database)

page 50210 "HISSanction Data Protocol"
{
    ApplicationArea = All;
    UsageCategory = History;
    Caption = 'Sanction Data Protocol';
    PageType = List;
    SourceTable = "HISSanction Data Protocol";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Transaction No."; Rec."Transaction No.") { }

                field("Date/Time"; Rec."Date/Time")
                {
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    Editable = false;
                }
                field("Origin Full Check"; Rec."Origin Full Check") { }
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Out. Name"; Rec."Out. Name") { }
                field("Out. City"; Rec."Out. City") { }
                field("Out. Country Code"; Rec."Out. Country Code") { }
                field("Out. Address"; Rec."Out. Address") { }
                field("Inc. Response"; Rec."Inc. Response")
                {
                    Editable = false;
                }
                field("Duration"; Rec.Duration)
                {
                    Editable = false;
                }
                field("Release Reason"; Rec."Release Reason") { }
                field("Release given"; Rec."Release given") { }
                field("Release given by"; Rec."Release given by")
                {
                    Editable = false;
                }
                field("Release given on/at"; Rec."Release given on/at")
                {
                    Editable = false;
                }
                field(SanctionStatus; SanctionStatus)
                {
                    Caption = 'Sanction Check Status in NAV';
                    Editable = false;
                }
                field("Position of the audit log ID"; Rec."Position of the audit log ID")
                {
                    Editable = false;
                }
                field("Date of the check in Zerberus"; Rec."Date of the check in Zerberus")
                {
                    Editable = false;
                }
                field("Time of testing in Zerberus"; Rec."Time of testing in Zerberus")
                {
                    Editable = false;
                }
                field("SAP User ID"; Rec."SAP User ID")
                {
                    Editable = false;
                }
                field("Status Address Check Zerberus"; Rec."Status Address Check Zerberus")
                {
                    Editable = false;
                }

                // Start HIS Ticket#200174764
                field("Sanction Check Request"; Rec."Sanction Check Request")
                {
                    Editable = false;
                }
                field("Sanction Check Response"; Rec."Sanction Check Response")
                {
                    Editable = false;
                }
                // Stop HIS Ticket#200174764
                field("Check Status"; Rec."API Check Status") { }
                field("Error Message"; Rec."API Error Message") { }

                field("Version No. of Sanc. List"; Rec."Version No. of Sanc. List")
                {
                    Editable = false;
                }
                field("ID of the audit log"; Rec."ID of the audit log")
                {
                    Editable = false;
                }
                field("Entry No. of suspect enties"; Rec."Entry No. of suspect enties")
                {
                    Editable = false;
                }
                field("Type of suspected case"; Rec."Type of suspected case")
                {
                    Editable = false;
                }
                field("ID of list entry"; Rec."ID of list entry")
                {
                    Editable = false;
                }
                field("Percentage value of matching"; Rec."Percentage value of matching")
                {
                    Editable = false;
                }
                field("Rank of List Entries by pct."; Rec."Rank of List Entries by pct.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(SendCurrTransPerMail)
            {
                Caption = 'Send current Trans. per Mail';
                Image = SendMail;

                trigger OnAction()
                var
                    ZerberusSanctionCheckMgt: Codeunit HISZerberusSanctionCheckMgt;
                begin
                    ZerberusSanctionCheckMgt.SendMailToSCheckOfficer(Rec."Transaction No.");
                end;
            }
            action(CheckCurrTansaction)
            {
                Caption = 'Check current Transaction';
                Image = PreviewChecks;

                trigger OnAction()
                var
                    ZerberusSanctionCheckMgt: Codeunit HISZerberusSanctionCheckMgt;
                begin
                    ZerberusSanctionCheckMgt.RunSingleCheckFromLog(Rec."Transaction No.");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(SendCurrTransPerMail_Promoted; SendCurrTransPerMail)
                {
                }
                actionref(CheckCurrTansaction_Promoted; CheckCurrTansaction)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CheckStatus();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        CheckStatus();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CheckStatus();
    end;

    var
        SanctionStatus: Enum HISSanctionStatus;

    local procedure CheckStatus()
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
    begin
        case Rec.Type of
            Rec.Type::Customer:

                RecRefLoc.Open(Database::Customer);
            Rec.Type::Vendor:

                RecRefLoc.Open(Database::Vendor);
            else
                exit;
        end;
        FieldRefLoc := RecRefLoc.Field(1);

        FieldRefLoc.SetRange(Rec."No.");
        if RecRefLoc.FindFirst() then begin
            FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status
            SanctionStatus := FieldRefLoc.Value;
        end;
    end;
}
