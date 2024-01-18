page 50200 "HISSAP Interface Setup"
{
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
    SourceTable = "SAP Interface Setup";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("SAP Interface active"; "SAP Interface active")
                {
                }
                field("Accounting Unit"; "Accounting Unit")
                {
                }
            }
            group("Import G/L Data")
            {
                Caption = 'Import G/L Data';
                field("G/L Data Import Jnl. Tmp. Name"; "G/L Data Import Jnl. Tmp. Name")
                {
                }
                field("G/L Data Import Jnl. Batch"; "G/L Data Import Jnl. Batch")
                {
                }
                field("SAP Source Code"; "SAP Source Code")
                {
                }
                field("Inc. G/L Acc. for TE Postings"; "Inc. G/L Acc. for TE Postings")
                {
                }
                field("Clearing account for TE Post."; "Clearing account for TE Post.")
                {
                }
            }
            group("TE-Account")
            {
                Caption = 'TE-Account';
                field("Jnl. Tmp. Name f. bal. Vend."; "Jnl. Tmp. Name f. bal. Vend.")
                {
                }
                field("Jnl. Batch f. bal. Vend"; "Jnl. Batch f. bal. Vend")
                {
                }
                field("SAP Payment Method Code"; "SAP Payment Method Code")
                {
                }
                field("Auto close Vend. Ledg. Entry"; "Auto close Vend. Ledg. Entry")
                {
                }
            }
            group("Zerberus Sanction Check")
            {
                Caption = 'Zerberus Sanction Check';
                field("Sanction check active"; "Sanction check active")
                {
                }
                field("Save Response in Database"; "Save Response in Database")
                {
                }
                field("Transation Nos."; "Transation Nos.")
                {
                }
                field("S. Check Endpoint Address"; "S. Check Endpoint Address")
                {
                }
                field("S. Check Endpoint Address 2"; "S. Check Endpoint Address 2")
                {
                }
                field("Sanction Check Username"; "Sanction Check Username")
                {
                }
                field("Sanction Check Password"; "Sanction Check Password")
                {
                    ExtendedDatatype = Masked;
                }
                field("S. Check E-Mail Recipient"; "S. Check E-Mail Recipient")
                {
                }
                field("E-Mail Subject"; "E-Mail Subject")
                {
                }
                field("E-Mail Body Text Code"; "E-Mail Body Text Code")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("County Code Mapping")
            {
                Caption = 'County Code Mapping';
                Image = MapSetup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Calendar Setup";
            }
            action("Sanction Data Protocol")
            {
                Caption = 'Sanction Data Protocol';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sanction Data Protocol";
            }
            action("Payroll Data Buffer")
            {
                Caption = 'Payroll Data Buffer';
                Image = Journal;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Payroll Data Buffer List";
            }
            action("SAP Interface Protocol")
            {
                Image = ElectronicRegister;
                RunObject = Page "SAP Interface Protocol";
                RunPageView = SORTING ("Entry No.")
                              ORDER(Descending);
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;
    end;
}

