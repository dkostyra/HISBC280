page 50043 "HISZDE-Lines slim"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'ZDE-Lines';
    PageType = Card;
    SourceTable = "ZDE-Line";

    layout
    {
        area(content)
        {
            group(Control50000)
            {
                ShowCaption = false;
                fixed(Control50001)
                {
                    ShowCaption = false;
                    group(Control50002)
                    {
                        ShowCaption = false;
                        field(JobNoFilterActivated; "Job No.")
                        {
                            LookupPageID = "Job List - Choice";
                            ShowMandatory = JobMandatory;
                            Visible = TeamFilterActivated;

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                // START PSA059.stw
                                PSATimeMgt.JobNoOnLookup("Res.-No.", "Job No.");
                                if xRec."Job No." <> "Job No." then begin
                                    Validate("Job No.");
                                    Commit;  // A Dimension Set could have been created, Commit is necessary unfortunatelly
                                    GetActivity;
                                end;
                                // STOP PSA059.stw
                            end;

                            trigger OnValidate()
                            begin
                                // START PSA059.stw
                                jobNoOnvalidate;
                                // STOP PSA059.stw
                            end;
                        }
                        field(JobNoFilterDeActivated; "Job No.")
                        {
                            LookupPageID = "Job List - Choice";
                            ShowMandatory = JobMandatory;
                            Visible = TeamFilterDeActivated;

                            trigger OnValidate()
                            begin
                                // START PSA059.stw
                                jobNoOnvalidate;
                                // STOP PSA059.stw
                            end;
                        }
                        field("Job Description"; "Job Description")
                        {
                            DrillDown = false;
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
                            Visible = false;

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
                            Visible = false;
                        }
                        field("Work Package Code"; "Work Package Code")
                        {
                            Editable = false;
                            ShowMandatory = JobMandatory;

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                GetActivity;
                            end;
                        }
                        field("Phase Code"; "Phase Code")
                        {
                            Editable = false;
                            Visible = false;
                        }
                        field("Task Code"; "Task Code")
                        {
                            Editable = false;
                            Visible = false;
                        }
                        field("Step Code"; "Step Code")
                        {
                            Editable = false;
                            Visible = false;
                        }
                        field(Description; Description)
                        {
                        }
                        field("Description 2"; "Description 2")
                        {
                            Visible = false;
                        }
                        field(Comment; Comment)
                        {

                            trigger OnDrillDown()
                            begin
                                // start psa056.m
                                CurrPage.SaveRecord;
                                Commit;
                                ZDEComments;
                                CurrPage.Update;
                                // stop psa056.mr
                            end;
                        }
                        field("Reason Absence Code"; "Reason Absence Code")
                        {
                            Visible = false;

                            trigger OnValidate()
                            begin
                                // START PSA055.stw
                                TimeMandatory := IsTVTimeNecessary;
                                JobMandatory := IsJobMandatory;
                                // STOP PSA055.stw
                            end;
                        }
                        field("Start Time"; "Start Time")
                        {
                            ShowMandatory = TimeMandatory;
                            Visible = ShowStartEndTime;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field("End Time"; "End Time")
                        {
                            ShowMandatory = TimeMandatory;
                            Visible = ShowStartEndTime;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field("Break Minutes"; "Break Minutes")
                        {
                            BlankZero = true;
                            Editable = NoTimeFieldsEditable;
                            Visible = false;
                        }
                        field("Quantity in Minutes"; "Quantity in Minutes")
                        {
                            BlankZero = true;
                            ShowMandatory = true;
                            Visible = false;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field("Break Time"; "Break Time")
                        {
                            Editable = NoTimeFieldsEditable;
                            Visible = ShowStartEndTime;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field(Quantity; Quantity)
                        {
                            BlankZero = true;
                            Editable = NoTimeFieldsEditable;
                            ShowMandatory = true;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field("Qty. to Complete"; "Qty. to Complete")
                        {
                            BlankZero = true;

                            trigger OnValidate()
                            begin
                                // START PSA060.stw
                                CurrPage.Update;
                                // STOP PSA060.stw
                            end;
                        }
                        field("To-Do Progress"; "To-Do Progress")
                        {
                            BlankZero = true;
                        }
                        field("Invoicing Quantity"; "Invoicing Quantity")
                        {
                            BlankZero = true;
                            Visible = false;
                        }
                        field(Chargeable; Chargeable)
                        {
                            Visible = false;
                        }
                        field("Invoicing Type"; "Invoicing Type")
                        {
                            Visible = false;
                        }
                        field("To-Do Invoicing %"; "To-Do Invoicing %")
                        {
                            Visible = false;
                        }
                        field("To-Do Chargeable"; "To-Do Chargeable")
                        {
                            Visible = false;
                        }
                        field("Job Document No."; "Job Document No.")
                        {
                            Visible = false;
                        }
                        field("Job Document Line No."; "Job Document Line No.")
                        {
                            Visible = false;
                        }
                        field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                        {
                            Visible = false;
                        }
                        field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                        {
                            Visible = false;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        ZDEComments;
                        // START PSA052.stw
                        CurrPage.Update;
                        // STOP PSA052.stw
                    end;
                }
                action("&Dimensions")
                {
                    Caption = '&Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        // START PSA048.stw
                        ShowDimensions;
                        CurrPage.SaveRecord;
                        // STOP PSA048.stw
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Get &Work Package")
                {
                    Caption = 'Get &Work Package';
                    Ellipsis = true;
                    Image = TransferToLines;

                    trigger OnAction()
                    begin
                        GetActivity;
                        // START PSA052.stw
                        CurrPage.Update;
                        // STOP PSA052.stw
                    end;
                }
                action("Get last activity")
                {
                    Caption = 'Get last activity';
                    Image = ServiceCode;

                    trigger OnAction()
                    begin
                        CopyLine;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        // START PSA055.stw
        TimeMandatory := IsTVTimeNecessary;
        JobMandatory := IsJobMandatory;
        // STOP PSA055.stw
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        // START PSA060.stw
        "Start Time" := 0T;
        "End Time" := 0T;
        Clear("Break Time");
        "Break Minutes" := 0;
        Quantity := 0;
        CurrPage.SaveRecord;
        CurrPage.Update(false);
        // STOP PSA060.stw
    end;

    trigger OnInit()
    begin
        // START PSA055.stw
        NoTimeFieldsEditable := true;
        // STOP PSA033.stw
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        // START PSA080.stw
        NoTimeFieldsEditable := not IsTVTimeNecessary;
        // STOP PSA080.stw
    end;

    trigger OnOpenPage()
    var
        _KVS_: Decimal;
        JobSetup: Record "Jobs Setup";
    begin
        // START PSA055.stw
        NoTimeFieldsEditable := not IsTVTimeNecessary;
        // STOP PSA033.stw
        // START PSA059.stw
        getJobSetup;
        TeamFilterActivated := JobSetup."Job-Team Filter On Time-Post.";
        TeamFilterDeActivated := not TeamFilterActivated;
        // STOP PSA059.stw
        // START KVS002.slu
        if JobSetup.Get then begin
            if JobSetup."TempVision Integration" = JobSetup."TempVision Integration"::Quantities then begin
                ShowStartEndTime := false;
            end else begin
                ShowStartEndTime := true;
            end;
        end;
        // STOP KVS002.SLU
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

