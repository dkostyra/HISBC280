pageextension 50195 HISpageextension50195 extends KVSPSATimeSheetCard
{
    // #1..42
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     157          Add Action "Create TE Account" (Used by Subscriber) in CU 50616
    //                         215          Add Action Start Employee Planning
    //                         219          New Field: TimeSheetHeader."Resource Name"
    // 004 2022-02-11  mfe     KT1587       ECM FilePlan Line added
    // 005 2022-02-25  mfe     KT1587_01    add JobNo to all timesheet-documents, if JobNo changed or a line is deleted
    //
    // 000 2022-07-14  mfe                  Merged from NAV2016 (ECM)
    // 007 2022-11-02  mfe                  System.Array ECMFiledList problem fixed 32-bit/64-bit
    // 008 2023-04-14  mfe     HOER46-84    ECMBridge functions only in Windows-Client.
    layout
    {
        //Unsupported feature: Property Modification (Name) on "CustomerText3(Control 5025871)".

        //Unsupported feature: Code Modification on "JobNoFilterActivated(Control 5025908).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA013.stw
        JobNoOnValidation;
        // STOP PSA013.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3

        // Start KVS005 + KVS006
        // Start KVS008.mfe
        if CurrentClientType = CLIENTTYPE::Windows then
           UpdateECMDocsOnJobValidate;
        // UpdateECMDocsOnJobValidate;
        // Stop KVS008.mfe
        // Stop KVS005 + KVS006
        */
        //end;

        //Unsupported feature: Code Modification on "JobNoFilterDeActivated(Control 5025879).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA013.stw
        JobNoOnValidation;
        // STOP PSA013.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        // Start KVS005 + KVS006
        // Start KVS008.mfe
        if CurrentClientType = CLIENTTYPE::Windows then
          UpdateECMDocsOnJobValidate;
        // UpdateECMDocsOnJobValidate;
        // Stop KVS008.mfe
        // Stop KVS005 + KVS006
        */
        //end;
        addafter("Resource No.")
        {
            field("HISResource Name"; Rec."Resource Name")
            {
                ApplicationArea = All;
                Caption = 'Ressourcenname';
                Description = 'KVS New';
                Editable = false;
            }

            field(HISExpenses; Rec."HISExpense Amount")
            {
                ApplicationArea = All;
            }
        }
        // addafter(ActivityDetailsFactBox)
        // {
        //     part("FilePlan Line"; "FilePlan Line")
        //     {
        //         Caption = 'DMS FilePlan';
        //         SubPageLink = Template = CONST('TextField1,IntField1'),
        //                       "Table Id" = CONST(951),
        //                       TextField1 = FIELD("Time Sheet No."),
        //                       IntField1 = FIELD("Line No.");
        //         Visible = FilePlanActive;
        //     }
        // }
    }
    actions
    {
        addlast("F&unctions")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HISKVS_CreateTEAccount)
                {
                    ApplicationArea = All;
                    Caption = 'Create Travel Account';
                    Description = 'KVS New';
                    Image = Travel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action(HISKVS_StartEmpPlanning)
                {
                    ApplicationArea = All;
                    Caption = 'Personal Planning';
                    Description = 'KVS New';
                    Image = AbsenceCalendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // START KVS003.stw
                        Rec.StartPersPlanningT();
                        // STOP KVS003.stw
                    end;
                }
                action(HISConvertToIndustryMinutes)
                {
                    ApplicationArea = All;
                    Caption = 'Convert To Industry Minutes';

                    trigger OnAction()
                    begin
                        ConvToIndustry();
                    end;
                }
            }
        }
    }
    // ToDo : ECM File Plan Integration
    // GeneralLib: Codeunit "ECM Management";
    // ECMBridge: Codeunit ECMBridge;
    // FilePlanActive: Boolean;

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnAfterGetCurrRecord;
    // Start psa01.dde
    CalcFields("Resource No.");
    // Stop psa01.dde
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4

    // Start KVS004
    if FilePlanActive then begin
      CurrPage."FilePlan Line".PAGE.InitECMBridge('Time Sheet Line','',0,0,true,CurrPage.ObjectId);
    end;
    // Stop KVS004
    */
    //end;

    //Unsupported feature: Code Insertion on "OnDeleteRecord".

    //trigger OnDeleteRecord(): Boolean
    //begin
    /*
    // Start KVS005
    // Start KVS008.mfe
    if CurrentClientType = CLIENTTYPE::Windows then
      EcmRemoveJobNoFromDocs("Job No.","Time Sheet No.");
    // EcmRemoveJobNoFromDocs("Job No.","Time Sheet No.");
    // Stop KVS008.mfe
    exit(true);
    // Stop KVS005
    */
    //end;

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Time Sheet No." <> '' then
      CurrTimeSheetNo := "Time Sheet No."
    else
    #4..14
    // start psa020.dm
    InitProgressFields;
    // stop psa020.dm
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17

    // START KVS001.stw
    TimeSheetHeader.CalcFields("Resource Name");
    // STOP KVS001.stw

    // Start KVS004 + KVS008.mfe
    if CurrentClientType = CLIENTTYPE::Windows then
      FilePlanActive := GeneralLib.ECMActive(DATABASE::"Time Sheet Line",2);
    // FilePlanActive := GeneralLib.ECMActive(DATABASE::"Time Sheet Line",2);
    // Stop KVS004 + KVS008.mfe
    */
    //end;

    local procedure _ECM_()
    begin
    end;
    // ToDo : ECM Bridge Inztegration
    /*
        local procedure EcmAddJobNoToDocs(JobNoPar: Code[20]; TimeSheetNrPar: Code[20]): Boolean
        var
            ECMBridgeLoc: Codeunit ECMBridge;

            QueryLoc: DotNet Query;
            ParameterBuilderLoc: DotNet ParameterBuilder;

            ECMFieldList: DotNet Array;

            ECMField: DotNet Field;
            ParamaterLoc: Text;
            TimeSheetNoText: Text[30];
            ParameterLoc2: Text;
            ParameterUpdLoc: Text;
            ParameterNewLoc: Text;
            arrayCurrVorgangsNrLoc: array[1000] of Text;
            QueryCategoryLoc: Text;
            HitCountLoc: Integer;
            jLoc: Integer;
            kLoc: Integer;
            countMaxLoc: Integer;
            AnzPlanLfdNrFouncLoc: Boolean;
            UpdateOkLoc: Boolean;
            ERROR001: Label 'More then one document found.';
            ERROR002: Label 'Error while updating the document.';
            ERROR003: Label 'No connection to ECMBridge';
            ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
        begin
            // Start KVS003.mfe
            ECMBridgeLoc.InitECMBridge;
            QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
            ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

            TimeSheetNoText := Format(TimeSheetNrPar);
            ParameterBuilderLoc.Category := 'PSA/Projekte/Wochenbericht';
            ParameterBuilderLoc.AddField('ArbeitszeittabellenNr', TimeSheetNoText, true, true, 60000, false, 'String');
            ParamaterLoc := ParameterBuilderLoc.GetParameterString;

            QueryLoc.SetFieldValues(ParamaterLoc);
            HitCountLoc := QueryLoc.Search;
            if HitCountLoc > 0 then begin
                repeat
                    QueryCategoryLoc := QueryLoc.GetValue('$Category');
                    if QueryCategoryLoc = 'PSA/Projekte/Wochenbericht' then begin
                        ParameterLoc2 := QueryLoc.GetIndexValues;
                        ParameterBuilderLoc.Clear;
                        countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                        //Read field list from parameterstring 'ParameterLoc2'
                        // Start KVS007.mfe
                        //      ECMFieldList := ParameterBuilderLoc.Fields;
                        // Stop KVS007.mfe
                        kLoc := 0;
                        AnzPlanLfdNrFouncLoc := false;
                        //Get all fields by name from parameter 'Projektnummer' and build the current array of process numbers
                        // Start KVS007.mfe
                        //      FOREACH ECMField IN ECMFieldList DO BEGIN
                        foreach ECMField in ParameterBuilderLoc.Fields do begin
                            // Stop KVS007.mfe
                            if ECMField.Name = 'Projektnummer' then begin
                                kLoc += 1;
                                arrayCurrVorgangsNrLoc[kLoc] := Format(ECMField.Value);
                                if arrayCurrVorgangsNrLoc[kLoc] = JobNoPar then
                                    AnzPlanLfdNrFouncLoc := true;
                            end;
                        end;
                        // AnzPlanLfdNr already exists, then do not add multiple times
                        if AnzPlanLfdNrFouncLoc = false then begin

                            // Add AnzPlanLfdNr in value table 'arrayCurrVorgangsNrLoc'
                            kLoc += 1;
                            SetValuetoArray(arrayCurrVorgangsNrLoc, kLoc, JobNoPar);

                            //Building a new parameter string with all fields in the array of AnzahlPlanLfdNrText
                            ParameterBuilderLoc.Clear();
                            for jLoc := 1 to kLoc do begin
                                ParameterBuilderLoc.AddField('Projektnummer', arrayCurrVorgangsNrLoc[jLoc], true, true, 0, false, 'String');
                            end;
                            //Get the new parameter string from the paramBuilder
                            ParameterUpdLoc := ParameterBuilderLoc.GetParameterString();
                            //Merge the new parameter string to the parameter string from the found document.
                            //  Existing fields and field values were ignored.
                            ParameterNewLoc := ParameterBuilderLoc.Update(ParameterLoc2, ParameterUpdLoc, true);

                            //Set the expanded field list and update the document
                            if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                                UpdateOkLoc := QueryLoc.Update;
                                if not UpdateOkLoc then begin
                                    Error(ERROR002);
                                    exit(false);
                                end;
                            end;
                        end;
                    end;
                until QueryLoc.Next = false;
            end;
            // Stop KVS003.mfe
        end;

        local procedure EcmRemoveJobNoFromDocs(JobNoPar: Code[20]; TimeSheetNrPar: Code[20]): Boolean
        var
            ERROR001: Label 'More then one document found.';
            ERROR002: Label 'Error while updating the document.';
            ERROR003: Label 'No connection to ECMBridge';
            ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
            ECMBridgeLoc: Codeunit HISECMBridge;
            [RunOnClient]
            QueryLoc: DotNet Query;
            ParameterBuilderLoc: DotNet ParameterBuilder;
            ParameterBuilderNewLoc: DotNet ParameterBuilder;
            [RunOnClient]
            ECMFieldList: DotNet Array;
            [RunOnClient]
            ECMField: DotNet Field;
            MyFieldValueLoc: Variant;
            ParamaterLoc: Text;
            TimeSheetNoText: Text[30];
            ParameterLoc2: Text;
            ParameterNewLoc: Text;
            QueryCategoryLoc: Text;
            MyFieldNameLoc: Text;
            MyFieldTypeLoc: Text;
            kLoc: Integer;
            countMaxLoc: Integer;
            SequenceNoLoc: Integer;
            HitCountLoc: Integer;
            AnzPlanLfdNrFouncLoc: Boolean;
            UpdateOkLoc: Boolean;
        begin
            // Start KVS003.mfe
            ECMBridgeLoc.InitECMBridge;
            QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
            ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

            TimeSheetNoText := Format(TimeSheetNrPar);
            ParameterBuilderLoc.Category := 'PSA/Projekte/Wochenbericht';
            ParameterBuilderLoc.AddField('ArbeitszeittabellenNr', TimeSheetNoText, true, true, 60000, false, 'String');
            ParamaterLoc := ParameterBuilderLoc.GetParameterString;

            QueryLoc.SetFieldValues(ParamaterLoc);
            HitCountLoc := QueryLoc.Search;
            if HitCountLoc > 0 then begin
                repeat
                    QueryCategoryLoc := QueryLoc.GetValue('$Category');
                    if QueryCategoryLoc = 'PSA/Projekte/Wochenbericht' then begin
                        ParameterLoc2 := QueryLoc.GetIndexValues;
                        ParameterBuilderLoc.Clear;
                        countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                        //Read field list from parameterstring 'ParameterLoc2'
                        // Start KVS007.mfe
                        //      ECMFieldList := ParameterBuilderLoc.Fields;
                        // Stop KVS007.mfe
                        kLoc := 0;
                        AnzPlanLfdNrFouncLoc := false;
                        //Get all fields by name from parameter 'AnzahlPlanLfdNr' and build the current array of process numbers
                        ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;
                        // Start KVS007.mfe
                        //      FOREACH ECMField IN ECMFieldList DO BEGIN
                        foreach ECMField in ParameterBuilderLoc.Fields do begin
                            // Stop KVS007.mfe
                            MyFieldValueLoc := ECMField.Value;
                            MyFieldNameLoc := Format(ECMField.Name);
                            MyFieldTypeLoc := Format(ECMField.DataType);
                            if MyFieldNameLoc = 'Projektnummer' then begin
                                if Format(MyFieldValueLoc) = JobNoPar then begin
                                    AnzPlanLfdNrFouncLoc := true;
                                end else begin
                                    SequenceNoLoc := 10000 + kLoc;
                                    ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                                    kLoc += 1;
                                end;
                            end else begin
                                SequenceNoLoc := 10000 + kLoc;
                                ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                                kLoc += 1;
                            end;
                        end;
                        // AnzPlanLfdNr already exists, then update without AnzPlanLfdNr
                        if AnzPlanLfdNrFouncLoc = true then begin
                            ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                            //        MESSAGE(ParameterNewLoc);
                            //Set the new field list and update the document
                            if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                                UpdateOkLoc := QueryLoc.Update;
                                if not UpdateOkLoc then begin
                                    Error(ERROR002);
                                    exit(false);
                                end;
                            end;
                        end;
                    end;
                until QueryLoc.Next = false;
            end;
            // Stop KVS003.mfe
        end;
    */
    local procedure SetValuetoArray(var ReturnValueVar: array[1000] of Text; var iVar: Integer; NewValuePar: Text)
    var
        ValueExistsLoc: Boolean;
        jLoc: Integer;
    begin
        // Start KVS003.mfe
        // Filled Returnvaluearray from function GetAlternativeValue
        if NewValuePar = '' then
            exit;
        ValueExistsLoc := false;
        for jLoc := 1 to iVar do
            if ReturnValueVar[jLoc] = NewValuePar then
                ValueExistsLoc := true;
        if (ValueExistsLoc = false) then begin
            iVar += 1;
            ReturnValueVar[iVar] := NewValuePar;
        end;
        // Stop KVS003.mfe
    end;
    /*
        local procedure UpdateECMDocsOnJobValidate()
        begin
            if (xRec."Job No." = '') and ("Job No." <> '') then
                EcmAddJobNoToDocs("Job No.", "Time Sheet No.");
            if (xRec."Job No." <> '') and ("Job No." = '') then
                EcmRemoveJobNoFromDocs(xRec."Job No.", "Time Sheet No.");
            if (xRec."Job No." <> "Job No.") then begin
                EcmRemoveJobNoFromDocs(xRec."Job No.", "Time Sheet No.");
                EcmAddJobNoToDocs("Job No.", "Time Sheet No.");
            end;
        end;
    */
    local procedure ConvToIndustry()
    var
        TimeSheetDetail: Record "Time Sheet Detail";
        TimeSheetLine: Record "Time Sheet Line";
        hours: Decimal;
        minutes: Decimal;
    begin

        TimeSheetDetail.SetRange("Time Sheet No.", Rec."No.");
        if TimeSheetDetail.FindSet(true) then
            repeat
                TimeSheetLine.Get(TimeSheetDetail."Time Sheet No.", TimeSheetDetail."Time Sheet Line No.");
                TimeSheetLine.CalcFields(HISExpenses);
                if not TimeSheetLine.HISExpenses then begin
                    hours := Round(TimeSheetDetail.Quantity, 1, '<');
                    minutes := (TimeSheetDetail.Quantity - hours) / 60;
                    if Confirm('Ändern zu %1', true, hours + (minutes * 100)) then begin
                        TimeSheetDetail.Validate(Quantity, (hours + (minutes * 100)));
                        TimeSheetDetail.Modify();
                    end;
                end;
            until TimeSheetDetail.Next() = 0;
    end;
}
