page 50200 "HISSAP Interface Setup"
{
    ApplicationArea = All;
    Caption = 'SAP Interface Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "HISSAP Interface Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("SAP Interface active"; Rec."SAP Interface active") { }
                field("Accounting Unit"; Rec."Accounting Unit") { }
            }
            group("Import G/L Data")
            {
                Caption = 'Import G/L Data';
                field("G/L Data Import Jnl. Tmp. Name"; Rec."G/L Data Import Jnl. Tmp. Name") { }
                field("G/L Data Import Jnl. Batch"; Rec."G/L Data Import Jnl. Batch") { }
                field("SAP Source Code"; Rec."SAP Source Code") { }
                field("Inc. G/L Acc. for TE Postings"; Rec."Inc. G/L Acc. for TE Postings") { }
                field("Clearing account for TE Post."; Rec."Clearing account for TE Post.") { }
            }
            group("TE-Account")
            {
                Caption = 'TE-Account';
                field("Jnl. Tmp. Name f. bal. Vend."; Rec."Jnl. Tmp. Name f. bal. Vend.") { }
                field("Jnl. Batch f. bal. Vend"; Rec."Jnl. Batch f. bal. Vend") { }
                field("SAP Payment Method Code"; Rec."SAP Payment Method Code") { }
                field("Auto close Vend. Ledg. Entry"; Rec."Auto close Vend. Ledg. Entry") { }
            }
            group("Zerberus Sanction Check")
            {
                Caption = 'Zerberus Sanction Check';
                field("Sanction check active"; Rec."Sanction check active") { }
                field("Allow using Pending Status"; Rec."Allow using Pending Status") { }
                field("Save Response in Database"; Rec."Save Response in Database") { }
                field("Transation Nos."; Rec."Transation Nos.") { }
                field("S. Check Endpoint Address"; Rec."S. Check Endpoint Address") { }
                field("S. Check Endpoint Address 2"; Rec."S. Check Endpoint Address 2") { }
                field("Sanction Check Username"; Rec."Sanction Check Username") { }
                field(SanctionCheckPassword; Password)
                {
                    Caption = 'Sanction Check Password';
                    ExtendedDatatype = Masked;

                    trigger OnValidate()
                    begin
                        Rec.SetPassword(Password);
                    end;
                }
                field("S. Check E-Mail Recipient"; Rec."S. Check E-Mail Recipient") { }
                field("E-Mail Subject"; Rec."E-Mail Subject") { }
                field("E-Mail Body Text Code"; Rec."E-Mail Body Text Code") { }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("County Code Mapping")
            {
                Caption = 'County Code Mapping';
                Image = MapSetup;
                RunObject = page KVSPSATVACalendarSetup;
            }
            action("Sanction Data Protocol")
            {
                Caption = 'Sanction Data Protocol';
                Image = CheckList;
                RunObject = page "HISSanction Data Protocol";
            }
            action("Payroll Data Buffer")
            {
                Caption = 'Payroll Data Buffer';
                Image = Journal;
                RunObject = page "HISPayroll Data Buffer List";
            }
            action("SAP Interface Protocol")
            {
                Caption = 'SAP Interface Protocol';
                Image = ElectronicRegister;
                RunObject = page "HISSAP Interface Protocol";
                RunPageView = sorting("Entry No.")
                              order(descending);
            }
            action("Incoming SAP HR Data")
            {
                Caption = 'Incoming SAP HR Data';
                Image = PersonInCharge;
                RunObject = Page IncomingHRCockpitDataList;
                RunPageView = sorting("Inc. G/L Data Header Entry No.") order(descending);

            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref("County Code Mapping_Promoted"; "County Code Mapping")
                {
                }
                actionref("Sanction Data Protocol_Promoted"; "Sanction Data Protocol")
                {
                }
                actionref("Payroll Data Buffer_Promoted"; "Payroll Data Buffer")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Password := Rec.GetPassword();
    end;

    var
        [NonDebuggable]
        Password: Text;
}
