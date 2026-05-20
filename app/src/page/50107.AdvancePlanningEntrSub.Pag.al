// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-25  AnMa    200179173   new Object
page 50107 "HISAdvance Planning Entr Sub"
{
    ApplicationArea = All;
    Caption = 'Advance Planning Entries Sub';
    PageType = ListPart;
    UsageCategory = none;
    SourceTable = "KVSADVAdvance Planning Entry";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job No."; Rec."Job No.")
                {
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Date of Invoice"; Rec."Date of Invoice")
                {
                }
                field("Advance Chain Entry No."; Rec."Advance Chain Entry No.")
                {
                }
                field("Advance Chain Description"; Rec."Advance Chain Description")
                {
                }
                field("Advance Invoice No."; Rec."Advance Invoice No.")
                {
                }
                field("Work Package Code"; Rec."KVSPSAADVWork Package Code")
                {
                }
                field("HIS Order No."; Rec."HIS Order No.")
                {
                }
                field("HISCustomer Reference No."; Rec."HISCustomer Reference No.")
                {
                }
                field("HISPosting Date"; Rec."HISPosting Date")
                {
                }
                field("HISRemaining Amount"; Rec."HISRemaining Amount")
                {
                }
                field("HISPurch. Inv. Posting Date"; Rec."HISPurch. Inv. Posting Date")
                {
                }
                field("HISPurchase Remaining Amount"; Rec."HISPurchase Remaining Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Navigate)
            {
                Caption = 'Search Entries', Comment = 'Posten suchen';
                ApplicationArea = All;
                Image = View;

                trigger OnAction()
                var
                    Navigate: Page Navigate;
                begin
                    if (Rec."HISPosting Date" <> 0D) then
                        Navigate.SetDoc(
                            Rec."HISPosting Date",
                            Rec."Advance Invoice No.")
                    else
                        Navigate.SetDoc(
                            Rec."HISPurch. Inv. Posting Date",
                            Rec."Advance Invoice No.");
                    Navigate.Run();
                end;
            }
        }
    }
    procedure SetJobFilter(JobNoFilter: Text)
    begin
        if JobNoFilter <> '' then
            Rec.SetRange("Job No.", JobNoFilter)
        else
            Rec.SetRange("Job No.");
        CurrPage.Update(false);
    end;

    procedure SetWorkPackageFilter(WorkPackageFilter: Text)
    begin
        if WorkPackageFilter <> '' then
            Rec.Setfilter("KVSPSAADVWork Package Code", '%1', WorkPackageFilter)
        else
            Rec.SetRange("KVSPSAADVWork Package Code");
        CurrPage.Update(false);
    end;

    procedure SetHisOrderNoFilter(HisOrderNoFilter: Text)
    begin
        if HisOrderNoFilter <> '' then
            Rec.Setfilter("HIS Order No.", '%1', HisOrderNoFilter)
        else
            Rec.SetRange("HIS Order No.");
        CurrPage.Update(false);
    end;
}
