#pragma implicitwith disable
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
    SourceTable = "HISSanction Data Protocol";

    layout
    {
        area(content)
        {
            repeater(Group)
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
                field("Sanction Check Response"; Rec."Sanction Check Response")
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
                    OptionCaption = 'Pending,Failed,Passed,Not Required,Skipped';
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
                    // ToDo : Zerberus Send Mail
                    //ZerberusSanctionCheckMgtLoc.SendMailToSCheckOfficer(Rec."Transaction No.");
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
                    // ToDo : Zerberus Single Check
                    //ZerberusSanctionCheckMgtLoc.RunSingleCheckFromLog(Rec."Transaction No.");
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
            Rec.Type::Customer:
                begin
                    RecRefLoc.Open(DATABASE::Customer);
                end;
            Rec.Type::Vendor:
                begin
                    RecRefLoc.Open(DATABASE::Vendor);
                end;
            else begin
                exit;
            end;
        end;
        FieldRefLoc := RecRefLoc.Field(1);

        FieldRefLoc.SetRange(Rec."No.");
        if RecRefLoc.FindFirst then begin
            FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status
            SanctionStatus := FieldRefLoc.Value;
        end;
    end;
}

#pragma implicitwith restore

