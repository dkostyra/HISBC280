page 50210 "HISSanction Data Protocol"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     209          Created

    Caption = 'Sanction Data Protocol';
    PageType = List;
    SourceTable = "Sanction Data Protocol";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Transaction No."; "Transaction No.")
                {
                }
                field("Date/Time"; "Date/Time")
                {
                    Editable = false;
                }
                field(Type; Type)
                {
                    Editable = false;
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Out. Name"; "Out. Name")
                {
                }
                field("Out. City"; "Out. City")
                {
                }
                field("Out. Country Code"; "Out. Country Code")
                {
                }
                field("Out. Address"; "Out. Address")
                {
                }
                field("Inc. Response"; "Inc. Response")
                {
                    Editable = false;
                }
                field("Duration"; Duration)
                {
                    Editable = false;
                }
                field("Sanction Check Response"; "Sanction Check Response")
                {
                    Editable = false;
                }
                field("Release Reason"; "Release Reason")
                {
                }
                field("Release given"; "Release given")
                {
                }
                field("Release given by"; "Release given by")
                {
                    Editable = false;
                }
                field("Release given on/at"; "Release given on/at")
                {
                    Editable = false;
                }
                field(SanctionStatus; SanctionStatus)
                {
                    Caption = 'Sanction Check Status in NAV';
                    Editable = false;
                    OptionCaption = 'Pending,Failed,Passed,Not Required,Skipped';
                }
                field("Position of the audit log ID"; "Position of the audit log ID")
                {
                    Editable = false;
                }
                field("Date of the check in Zerberus"; "Date of the check in Zerberus")
                {
                    Editable = false;
                }
                field("Time of testing in Zerberus"; "Time of testing in Zerberus")
                {
                    Editable = false;
                }
                field("SAP User ID"; "SAP User ID")
                {
                    Editable = false;
                }
                field("Status Address Check Zerberus"; "Status Address Check Zerberus")
                {
                    Editable = false;
                }
                field("Version No. of Sanc. List"; "Version No. of Sanc. List")
                {
                    Editable = false;
                }
                field("ID of the audit log"; "ID of the audit log")
                {
                    Editable = false;
                }
                field("Entry No. of suspect enties"; "Entry No. of suspect enties")
                {
                    Editable = false;
                }
                field("Type of suspected case"; "Type of suspected case")
                {
                    Editable = false;
                }
                field("ID of list entry"; "ID of list entry")
                {
                    Editable = false;
                }
                field("Percentage value of matching"; "Percentage value of matching")
                {
                    Editable = false;
                }
                field("Rank of List Entries by pct."; "Rank of List Entries by pct.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SendCurrTransPerMail)
            {
                Caption = 'Send current Trans. per Mail';
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
                begin
                    ZerberusSanctionCheckMgtLoc.SendMailToSCheckOfficer(Rec."Transaction No.");
                end;
            }
            action(CheckCurrTansaction)
            {
                Caption = 'Check current Transaction';
                Image = PreviewChecks;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ZerberusSanctionCheckMgtLoc: Codeunit "Zerberus Sanction Check Mgt.";
                begin
                    ZerberusSanctionCheckMgtLoc.RunSingleCheckFromLog(Rec."Transaction No.");
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CheckStatus;
    end;

    trigger OnAfterGetRecord()
    begin
        CheckStatus;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        CheckStatus;
    end;

    var
        SanctionStatus: Option Pending,Failed,Passed,"Not Required",Skipped;

    local procedure CheckStatus()
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
    begin
        case Rec.Type of
            Type::Customer:
                begin
                    RecRefLoc.Open(DATABASE::Customer);
                end;
            Type::Vendor:
                begin
                    RecRefLoc.Open(DATABASE::Vendor);
                end;
            else begin
                    exit;
                end;
        end;
        FieldRefLoc := RecRefLoc.Field(1);

        FieldRefLoc.SetRange("No.");
        if RecRefLoc.FindFirst then begin
            FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status
            SanctionStatus := FieldRefLoc.Value;
        end;
    end;
}

