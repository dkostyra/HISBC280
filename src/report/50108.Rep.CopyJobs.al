report 50108 "HISCopy Jobs"
{
    /*
    // ToDo : Check if Object still needed
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     528          Created

    Caption = 'Copy Jobs';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", "Bill-to Customer No.";

            trigger OnAfterGetRecord()
            begin
                CopyJob(Job."No.");
            end;

            trigger OnPreDataItem()
            begin
                if not Confirm(txtConfCopy, false, Job.Count) then
                    CurrReport.Break;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NewStartingDate; NewStartingDate)
                    {
                        Caption = 'New Starting Date';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        //IF SourceJobNo = '' THEN BEGIN
        //  ERROR(C_SourceJobNoErr);
        //END;
    end;

    var
        SourceJobNo: Code[20];
        C_SourceJobNoErr: Label 'The source project must be specified from which the copy is to be made.';

        SourceJob: Record Job;
        NewStartingDate: Date;
        txtConfCopy: Label 'Do you really want to copy %1 Jobs?';

    local procedure CopyJob(JobNo: Code[20])
    var
        NewJob: Record Job;
    begin

        NewJob.Init;
        NewJob.Insert(true);
        NewJob.Validate("Sell-to Customer No.", Job."Sell-to Customer No.");
        NewJob.Validate(Status, Job.Status);
        NewJob.Validate("Person Responsible", Job."Person Responsible");
        NewJob.Validate(KVSPSAPersonResponsibleSubstit, Job.KVSPSAPersonResponsibleSubstit);
        NewJob.Validate("KVSPSASalesperson Code", Job."KVSPSASalesperson Code");
        NewJob.Validate("KVSPSAResponsibility Center", Job."KVSPSAResponsibility Center");
        NewJob.Validate(Description, Job.Description);
        NewJob."Description 2" := Job."Description 2";
        NewJob."HISIndividual Field Caption 1" := Job."HISIndividual Field Caption 1";
        NewJob."HISIndividual Field Caption 2" := Job."HISIndividual Field Caption 2";
        NewJob."HISIndividual Field Caption 3" := Job."HISIndividual Field Caption 3";
        NewJob."HISIndividual Field Caption 4" := Job."HISIndividual Field Caption 4";
        NewJob."HISIndividual Field Caption 5" := Job."HISIndividual Field Caption 5";
        NewJob."HISIndividual Field Caption 6" := Job."HISIndividual Field Caption 6";
        NewJob."HISIndividual Field Value 1" := Job."HISIndividual Field Value 1";
        NewJob."HISIndividual Field Value 2" := Job."HISIndividual Field Value 2";
        NewJob."HISIndividual Field Value 3" := Job."HISIndividual Field Value 3";
        NewJob."HISIndividual Field Value 4" := Job."HISIndividual Field Value 4";
        NewJob."HISIndividual Field Value 5" := Job."HISIndividual Field Value 5";
        NewJob."HISIndividual Field Value 6" := Job."HISIndividual Field Value 6";
        NewJob.Validate("KVSPSAJob Type", Job."KVSPSAJob Type");
        NewJob.Validate("HISBusiness Area", Job."HISBusiness Area");
        NewJob.Validate("Adv./Paym. Planing Level", Job."Adv./Paym. Planing Level");
        NewJob.Validate("Posting Level for Job Doc.", Job."Posting Level for Job Doc.");
        NewJob.Validate("Starting Date", NewStartingDate);
        NewJob.Validate("VT Job No.", Job."No.");
        NewJob.Validate("Payment Terms Code", Job."Payment Terms Code");
        NewJob.Modify(true);
    end;
    */
}

