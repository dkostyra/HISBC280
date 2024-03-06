#pragma implicitwith disable
page 50200 "HISSAP Interface Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131          Created
    //                         209          New Group: "Zerberus Sanction Check"
    //                                      New Action: Sanction Data Protocol
    //                         134          New Fields:
    //                                       - "Inc. G/L Acc. for TE Postings"
    //                                       - "Clearing account for TE Post."
    //                         296          New Action: Payroll Data Buffer
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS030  2020-01-02  DAKO                 New Page Action "Interface Protocol"
    // 002 HIS030  2020-01-07  DAKO                 Mask Password field..
    // 003 HIS     2022-10-17  DAKO                 New Field "S. Check Endpoint Address 2"

    Caption = 'SAP Interface Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "HISSAP Interface Setup";

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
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
                field("Save Response in Database"; Rec."Save Response in Database") { }
                field("Transation Nos."; Rec."Transation Nos.") { }
                field("S. Check Endpoint Address"; Rec."S. Check Endpoint Address") { }
                field("S. Check Endpoint Address 2"; Rec."S. Check Endpoint Address 2") { }
                field("Sanction Check Username"; Rec."Sanction Check Username") { }
                field("Sanction Check Password"; Rec."Sanction Check Password")
                {
                    ExtendedDatatype = Masked;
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
            // ToDo : Calendar Setup
            // action("County Code Mapping")
            // {
            //     Caption = 'County Code Mapping';
            //     Image = MapSetup;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     RunObject = Page "Calendar Setup";
            // }
            action("Sanction Data Protocol")
            {
                Caption = 'Sanction Data Protocol';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "HISSanction Data Protocol";
            }
            action("Payroll Data Buffer")
            {
                Caption = 'Payroll Data Buffer';
                Image = Journal;
                Promoted = true;
                PromotedCategory = Process;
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
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

#pragma implicitwith restore
