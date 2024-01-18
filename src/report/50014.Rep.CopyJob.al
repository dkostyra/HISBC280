report 50014 "HISCopy Job"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     528          Created

    Caption = 'Copy Job';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING ("No.");

            trigger OnAfterGetRecord()
            begin
                SourceJob.Get(SourceJobNo);

                TestField("No.");

                Validate("Sell-to Customer No.", SourceJob."Sell-to Customer No.");
                Validate(Status, SourceJob.Status);
                Validate("Person Responsible", SourceJob."Person Responsible");
                Validate("Person Responsible Substitute", SourceJob."Person Responsible Substitute");
                Validate("Salesperson Code", SourceJob."Salesperson Code");
                Validate("Responsibility Center", SourceJob."Responsibility Center");
                Validate(Description, SourceJob.Description);
                "Description 2" := SourceJob."Description 2";
                "Individual Field Caption 1" := SourceJob."Individual Field Caption 1";
                "Individual Field Caption 2" := SourceJob."Individual Field Caption 2";
                "Individual Field Caption 3" := SourceJob."Individual Field Caption 3";
                "Individual Field Caption 4" := SourceJob."Individual Field Caption 4";
                "Individual Field Caption 5" := SourceJob."Individual Field Caption 5";
                "Individual Field Caption 6" := SourceJob."Individual Field Caption 6";
                "Individual Field Value 1" := SourceJob."Individual Field Value 1";
                "Individual Field Value 2" := SourceJob."Individual Field Value 2";
                "Individual Field Value 3" := SourceJob."Individual Field Value 3";
                "Individual Field Value 4" := SourceJob."Individual Field Value 4";
                "Individual Field Value 5" := SourceJob."Individual Field Value 5";
                "Individual Field Value 6" := SourceJob."Individual Field Value 6";
                Modify(true);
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
                    field(SourceJobNo; SourceJobNo)
                    {
                        Caption = 'Source Job No.';
                        TableRelation = Job;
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
        if SourceJobNo = '' then begin
            Error(C_SourceJobNoErr);
        end;
    end;

    var
        SourceJobNo: Code[20];
        C_SourceJobNoErr: Label 'The source project must be specified from which the copy is to be made.';
        SourceJob: Record Job;
}

