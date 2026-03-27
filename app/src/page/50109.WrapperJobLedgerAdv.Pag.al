// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-19  AnMa    200179173   new Object

page 50109 "HIS Wrapper JobLedgerAdv"
{
    Caption = 'Job Ledger Entries - Overview';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Job Ledger Entry";
    SourceTableTemporary = true;
    Editable = true;

    layout
    {
        area(Content)
        {
            group(Filters)
            {
                Caption = 'Filter';

                field(JobNoFilter; JobNoFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Job No.';
                    TableRelation = Job."No.";
                    trigger OnValidate()
                    var
                        JobRec: record Job;
                    begin
                        if JobRec.Get(JobNoFilter) then
                            JobDescription := JobRec.Description
                        else
                            Clear(JobDescription);

                        CurrPage.JobLedgerAdv.Page.SetJobFilter(JobNoFilter);
                        CurrPage.AdvanceJoBLedgerEntries.Page.SetJobFilter(JobNoFilter);
                        CurrPage.Update(false);
                    end;
                }
                field(JobDescription; JobDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
                field(WorkPackageFilter; WorkPackageFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Work Package';
                    TableRelation = "KVSPSAWork Package".Code;
                    trigger OnValidate()
                    begin
                        CurrPage.JobLedgerAdv.Page.SetWorkPackageFilter(WorkPackageFilter);
                        CurrPage.AdvanceJoBLedgerEntries.Page.SetWorkPackageFilter(WorkPackageFilter);
                        CurrPage.Update(false);
                    end;
                }
                field(HisOrderNoFilter; HisOrderNoFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Order No.';
                    trigger OnValidate()
                    begin
                        CurrPage.JobLedgerAdv.Page.SetHisOrderNoFilter(HisOrderNoFilter);
                        CurrPage.AdvanceJoBLedgerEntries.Page.SetHisOrderNoFilter(HisOrderNoFilter);
                        CurrPage.Update(false);
                    end;
                }

            }
            part(JobLedgerAdv; "HISJobLedgerAdvLedgerEntries")
            {
                Caption = 'Job Ledger Entries';
            }
            part(AdvanceJoBLedgerEntries; "HISAdvance Planning Entr Sub")
            {
                Caption = 'Advance Job Ledger Entries';
            }
        }
    }
    trigger OnOpenPage()
    begin
        if Rec.GetFilter("Job No.") <> '' then
            JobNoFilter := DelChr(Rec.Getfilter("Job No."), '=', '@*');
        if Rec.GetFilter("KVSPSAWork Package Code") <> '' then
            WorkPackageFilter := DelChr(Rec.Getfilter("KVSPSAWork Package Code"), '=', '@*');

        if JobNoFilter <> '' then begin
            CurrPage.JobLedgerAdv.Page.SetJobFilter(JobNoFilter);
            CurrPage.AdvanceJoBLedgerEntries.Page.SetJobFilter(JobNoFilter);
        end;

        if WorkPackageFilter <> '' then begin
            CurrPage.JobLedgerAdv.Page.SetWorkPackageFilter(WorkPackageFilter);
            CurrPage.AdvanceJoBLedgerEntries.Page.SetWorkPackageFilter(WorkPackageFilter);
        end;
        CurrPage.Update(false);
    end;

    var
        JobNoFilter: Text;
        WorkPackageFilter: Text;
        HisOrderNoFilter: Code[20];
        JobDescription: Text;
}