page 50044 "HISZDE-Lines slim new"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "ZDE-Line";
    SourceTableTemporary = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                group(Control50003)
                {
                    ShowCaption = false;
                    group(Control50004)
                    {
                        ShowCaption = false;
                        field(JobNoFilterActivated; "Job No.")
                        {
                            LookupPageID = "Job List - Choice";
                            ShowMandatory = JobMandatory;
                            Visible = TeamFilterActivated;

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                PSATimeMgt.JobNoOnLookup("Res.-No.", "Job No.");
                                if xRec."Job No." <> "Job No." then begin
                                    Validate("Job No.");
                                    Commit;  // A Dimension Set could have been created, Commit is necessary unfortunatelly
                                    GetActivity;
                                end;
                            end;

                            trigger OnValidate()
                            begin
                                jobNoOnvalidate;
                            end;
                        }
                        field(JobNoFilterDeActivated; "Job No.")
                        {
                            LookupPageID = "Job List - Choice";
                            ShowMandatory = JobMandatory;
                            Visible = TeamFilterDeActivated;

                            trigger OnValidate()
                            begin
                                jobNoOnvalidate;
                            end;
                        }
                        field("Job Description"; "Job Description")
                        {
                        }
                        field("ZDE No."; "ZDE No.")
                        {
                        }
                        field("To-Do No."; "To-Do No.")
                        {

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                GetActivity;
                            end;
                        }
                        field("Service Document No."; "Service Document No.")
                        {

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                ServiceItemLine: Record "Service Item Line";
                                ServiceItemLineForm: Page "Service Item Lines";
                            begin
                                ServiceItemLine.SetRange("Document Type", ServiceItemLine."Document Type"::Order);
                                if "Job No." <> '' then
                                    ServiceItemLine.SetRange("Job No.", "Job No.");
                                if ("Service Document No." <> '') and ("Service Line No." <> 0) then
                                    if ServiceItemLine.Get(1, "Service Document No.", "Service Line No.") then;

                                Clear(ServiceItemLineForm);
                                ServiceItemLineForm.SetTableView(ServiceItemLine);
                                ServiceItemLineForm.SetRecord(ServiceItemLine);
                                ServiceItemLineForm.LookupMode(true);
                                if ServiceItemLineForm.RunModal = ACTION::LookupOK then begin
                                    ServiceItemLineForm.GetRecord(ServiceItemLine);
                                    "Service Document No." := ServiceItemLine."Document No.";
                                    "Service Line No." := ServiceItemLine."Line No.";
                                    if "Job No." <> ServiceItemLine."Job No." then begin
                                        Validate("Job No.", ServiceItemLine."Job No.");
                                        if ServiceItemLine."Work Package Code" <> '' then begin
                                            Validate("Work Package Code", ServiceItemLine."Work Package Code");
                                            "Phase Code" := ServiceItemLine."Phase Code";
                                            "Task Code" := ServiceItemLine."Task Code";
                                            "Step Code" := ServiceItemLine."Step Code";
                                            "Work Type Code" := ServiceItemLine."Work Type Code";
                                        end else begin
                                            Commit;
                                            GetActivity;
                                        end;
                                    end;
                                end;
                            end;
                        }
                        field("Service Line No."; "Service Line No.")
                        {
                        }
                        field("Work Package Code"; "Work Package Code")
                        {

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                GetActivity;
                            end;
                        }
                        field("Phase Code"; "Phase Code")
                        {
                        }
                        field("Task Code"; "Task Code")
                        {
                        }
                        field("Step Code"; "Step Code")
                        {
                        }
                        field(Description; Description)
                        {
                        }
                        field("Description 2"; "Description 2")
                        {
                        }
                        field(Comment; Comment)
                        {

                            trigger OnDrillDown()
                            begin
                                CurrPage.SaveRecord;
                                Commit;
                                ZDEComments;
                                CurrPage.Update;
                            end;
                        }
                        field("Reason Absence Code"; "Reason Absence Code")
                        {

                            trigger OnValidate()
                            begin
                                TimeMandatory := IsTVTimeNecessary;
                                JobMandatory := IsJobMandatory;
                            end;
                        }
                        field("Start Time"; "Start Time")
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("End Time"; "End Time")
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("Break Minutes"; "Break Minutes")
                        {
                        }
                        field("Quantity in Minutes"; "Quantity in Minutes")
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("Break Time"; "Break Time")
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field(Quantity; Quantity)
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("Qty. to Complete"; "Qty. to Complete")
                        {

                            trigger OnValidate()
                            begin
                                CurrPage.Update;
                            end;
                        }
                        field("To-Do Progress"; "To-Do Progress")
                        {
                        }
                        field("Invoicing Quantity"; "Invoicing Quantity")
                        {
                        }
                        field(Chargeable; Chargeable)
                        {
                        }
                        field("Invoicing Type"; "Invoicing Type")
                        {
                        }
                        field("To-Do Invoicing %"; "To-Do Invoicing %")
                        {
                        }
                        field("To-Do Chargeable"; "To-Do Chargeable")
                        {
                        }
                        field("Job Document No."; "Job Document No.")
                        {
                        }
                        field("Job Document Line No."; "Job Document Line No.")
                        {
                        }
                        field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                        {
                        }
                        field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                        {
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        TimeMandatory := IsTVTimeNecessary;
        JobMandatory := IsJobMandatory;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        "Start Time" := 0T;
        "End Time" := 0T;
        Clear("Break Time");
        "Break Minutes" := 0;
        Quantity := 0;
        CurrPage.SaveRecord;
        CurrPage.Update(false);
    end;

    trigger OnInit()
    begin
        NoTimeFieldsEditable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        NoTimeFieldsEditable := not IsTVTimeNecessary;
    end;

    trigger OnOpenPage()
    begin
        NoTimeFieldsEditable := not IsTVTimeNecessary;
        getJobSetup;
        TeamFilterActivated := JobSetup."Job-Team Filter On Time-Post.";
        TeamFilterDeActivated := not TeamFilterActivated;
        if JobSetup.Get then begin
            if JobSetup."TempVision Integration" = JobSetup."TempVision Integration"::Quantities then begin
                ShowStartEndTime := false;
            end else begin
                ShowStartEndTime := true;
            end;
        end;
    end;

    var
        Job: Record Job;
        JobSetup: Record "Jobs Setup";
        PSATimeMgt: Codeunit "PSA Time Management";
        JobMandatory: Boolean;
        TimeMandatory: Boolean;
        [InDataSet]
        NoTimeFieldsEditable: Boolean;
        [InDataSet]
        TeamFilterActivated: Boolean;
        [InDataSet]
        TeamFilterDeActivated: Boolean;
        HasGotJobSetup: Boolean;
        _KVS_: Boolean;
        ShowStartEndTime: Boolean;

    local procedure getJobSetup()
    begin
        // START PSA059.stw
        if HasGotJobSetup then begin
            exit;
        end;
        JobSetup.Get;
        HasGotJobSetup := true;
        // STOP PSA059.stw
    end;

    local procedure jobNoOnvalidate()
    begin
        // START PSA059.stw
        Commit;
        if Job.Get("Job No.") and
           (Job."Posting Level for Time Posting" > 0)
        then
            GetActivity;

        TimeMandatory := IsTVTimeNecessary;
        JobMandatory := IsJobMandatory;
        // STOP PSA059.stw
    end;
}

