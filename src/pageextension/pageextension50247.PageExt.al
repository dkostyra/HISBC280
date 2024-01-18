pageextension 50247 HISpageextension50247 extends "ZDE-Lines Subform"
{
    // #1..32
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw                  Set Start End Time-visibility by Job Setup
    // HIS.DAKO: New Fields "Shortcut Dimension 1", "Shortcut Dimension 2"
    // 002 2023-07-13  kwe     HOER46-87    the following fields are filled automatically as soon as the user leaves the line:
    //                                      "LINE NO.", "JOB NO.", "JOB DESCRIPTION", DESCRIPTION, "WORK PACKAGE CODE", "TO-DO NO."
    layout
    {
        modify("Start Time")
        {
            Description = 'KVS Visibility by ShowStartEndTime';
            Visible = ShowStartEndTime;
        }
        modify("End Time")
        {
            Description = 'KVS Visibility by ShowStartEndTime';
            Visible = ShowStartEndTime;
        }
        modify("Break Time")
        {
            Description = 'KVS Visibility by ShowStartEndTime';
            Visible = ShowStartEndTime;
        }
        addafter("Job Document Line No.")
        {
            field("HISShortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
            {
            }
            field("HISShortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
            {
            }
        }
    }
    actions
    {
        addafter("Get last activity")
        {
            action("HISImport Lines")
            {
                Caption = 'Import Lines';
                ToolTip = 'The ZDE lines are summed up and imported into the ZDE header';

                trigger OnAction()
                var
                    ZDELineLoc: Record "ZDE-Line";
                    BreakTime: Decimal;
                begin
                    //Start kvs002.kwe
                    ZDELineLoc.SetRange("ZDE No.", "ZDE No.");
                    ZDELineLoc.SetRange(Date, Date);
                    ZDELineLoc.SetCurrentKey("Start Time");
                    ZDELineLoc.SetAscending("Start Time", true);


                    if ZDELineLoc.FindSet then begin
                        repeat
                            if ZDELineLoc."Start Time" < xRec."End Time" then begin
                                BreakTime += (ZDELineLoc."Start Time" - xRec."End Time");
                            end;
                        until ZDELineLoc.Next = 0;
                    end;
                    Message(Format(BreakTime));
                    if ZDELineLoc.FindFirst then begin
                        FromTime := ZDELineLoc."Start Time";
                    end;
                    Message(Format(ToTime));
                    if ZDELineLoc.FindLast then begin
                        ToTime := ZDELineLoc."End Time";
                    end;
                    Message(Format(FromTime));
                    //Stop kvs002.kwe
                end;
            }
        }
    }

    var
        _KVSV_: Boolean;
        [InDataSet]
        ShowStartEndTime: Boolean;
        ZDELine: Record "ZDE-Line" temporary;
        ZDEHeader: Record "ZDE-Header";
        FromTime: Time;
        ToTime: Time;
        BreakTime: Integer;


        //Unsupported feature: Code Modification on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA055.stw
        NoTimeFieldsEditable := not IsTVTimeNecessary;
        // STOP PSA055.stw

        // START PSA063.stw
        Clear(CustomerTextData);
        Clear(InternalTextData);
        // STOP PSA063.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8

        //Start kvsxxx.kwe
        "Line No." += xRec."Line No." + 10000;
        "Job No." := xRec."Job No.";
        "Job Description" := xRec."Job Description";
        Description := xRec.Description;
        "Work Package Code" := xRec."Work Package Code";
        "To-Do No." := xRec."To-Do No.";
        //Stop kvsxxx.kwe
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA055.stw
        NoTimeFieldsEditable := not IsTVTimeNecessary;
        // STOP PSA033.stw
        #4..9
        // Start psa065.dm
        InitProgressFields;
        // stop psa065.dm
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        // START KVS001.stw
        SetShowStartEndTime();
        // STOP KVS001.stw
        */
        //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure SetShowStartEndTime()
    var
        _KVS_: Boolean;
        JobsSetupLoc: Record "Jobs Setup";
    begin
        // START KVS001.stw
        JobsSetupLoc.Get;
        ShowStartEndTime := JobSetup."TempVision Integration" <> JobSetup."TempVision Integration"::Quantities;
        // STOP KVS001.stw
    end;

    local procedure CheckPreviousStartingDates()
    begin
    end;
}

