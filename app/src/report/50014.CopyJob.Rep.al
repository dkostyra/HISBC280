report 50014 "HISCopy Job"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     528          Created

    Caption = 'Copy Job';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.");

            trigger OnAfterGetRecord()
            begin
                SourceJob.Get(SourceJobNo);

                TestField("No.");

                Validate("Sell-to Customer No.", SourceJob."Sell-to Customer No.");
                Validate(Status, SourceJob.Status);
                Validate("Person Responsible", SourceJob."Person Responsible");
                Validate(KVSPSAPersonResponsibleSubstit, SourceJob.KVSPSAPersonResponsibleSubstit);
                Validate("KVSPSASalesperson Code", SourceJob."KVSPSASalesperson Code");
                Validate("KVSPSAResponsibility Center", SourceJob."KVSPSAResponsibility Center");
                Validate(Description, SourceJob.Description);
                "Description 2" := SourceJob."Description 2";
                "HISIndividual Field Caption 1" := SourceJob."HISIndividual Field Caption 1";
                "HISIndividual Field Caption 2" := SourceJob."HISIndividual Field Caption 2";
                "HISIndividual Field Caption 3" := SourceJob."HISIndividual Field Caption 3";
                "HISIndividual Field Caption 4" := SourceJob."HISIndividual Field Caption 4";
                "HISIndividual Field Caption 5" := SourceJob."HISIndividual Field Caption 5";
                "HISIndividual Field Caption 6" := SourceJob."HISIndividual Field Caption 6";
                "HISIndividual Field Value 1" := SourceJob."HISIndividual Field Value 1";
                "HISIndividual Field Value 2" := SourceJob."HISIndividual Field Value 2";
                "HISIndividual Field Value 3" := SourceJob."HISIndividual Field Value 3";
                "HISIndividual Field Value 4" := SourceJob."HISIndividual Field Value 4";
                "HISIndividual Field Value 5" := SourceJob."HISIndividual Field Value 5";
                "HISIndividual Field Value 6" := SourceJob."HISIndividual Field Value 6";
                Modify(true);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(SourceJobNoCtrl; SourceJobNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Source Job No.';
                        TableRelation = Job;
                    }
                }
            }
        }
    }

    labels { }

    trigger OnPreReport()
    begin
        if SourceJobNo = '' then
            Error(C_SourceJobNoErr);
    end;

    var
        SourceJob: Record Job;
        SourceJobNo: Code[20];
        C_SourceJobNoErr: Label 'The source project must be specified from which the copy is to be made.';
}
