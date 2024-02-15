codeunit 50200 "SAP Incoming HR Cockpit Data"
{// ToDo : Fix CUI SAP Incoming HR Cockpit Data
    /*
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     131          Created
    //                         256          Code added for status ignored
    //                                      Error Handling optimized
    //                         1162         Post Code/City (HIS002)
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS022  2019-11-11  DAKO    Zerberus     SAP Protocol, several counters
    // 002 HIS076  2020-04-30  DAKO    100052106    No Validation for Post Code and City

    Permissions = TableData "Cust. Ledger Entry" = m,
                  TableData "Reminder/Fin. Charge Entry" = i;

    trigger OnRun()
    var
        IncomingHRCockpitDataHdrLoc: Record "Incoming HR Cockpit Data Hdr.";
    begin
        // Run Codeunit from Job Queue
        IncomingHRCockpitDataHdrLoc.SetRange(Status, IncomingHRCockpitDataHdrLoc.Status::Imported);
        if not IncomingHRCockpitDataHdrLoc.FINDSET(FALSE) then begin
            exit;
        end;
        repeat
            TransferData(IncomingHRCockpitDataHdrLoc."Entry No.");
        until IncomingHRCockpitDataHdrLoc.Next = 0;
    end;

    var
        MappingFieldNo: array[100] of Integer;
        MaxArrayNoMappingFieldNo: Integer;
        C_ValuenotExistsErr: Label 'The value%1 of field %2 does not exist in table%3!';
        C_ValueExistErr: Label 'The value%1 of field %2 already exist in table%3!';
        C_AccUnitErr: Label 'The imported accounting unit %1 does not equal the value in %2.';
        C_DeleteErrorLogConfirm: Label 'Should the existing errors be deleted? The data records cannot be transferred afterwards.';
        C_DataAlreadyTransferedErr: Label 'The record ist already transfered.';
        HISMgt: Codeunit "HIS Management";
        iCountNew: Integer;
        iCountUpdate: Integer;
        iCountError: Integer;

    internal procedure TransferData(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        IncomingHRDataHeaderLoc: Record "Incoming HR Cockpit Data Hdr.";
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        UserSetupLoc: Record "User Setup";
    begin
        if IncomingHRDataHeaderEntryNoPar = 0 then begin
            exit;
        end;
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            HISMgt.InsertSAPProtocol('HRDATA', 0, 1, 'SAP Interface inactive', IncomingHRDataHeaderEntryNoPar);  //dako++
            exit;
        end;

        UserSetupLoc.Get(UserId);
        UserSetupLoc.TestField("HISSAP Interface Administrator", true);

        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.IsEmpty then begin
            exit;
        end;

        if not CheckHRData(IncomingHRDataHeaderEntryNoPar) then begin
            HISMgt.InsertSAPProtocol('HRDATA', 0, 1, 'Check HR Data failed.', IncomingHRDataHeaderEntryNoPar);  //dako++
            exit;
        end;
        TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar);
        TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar);

        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Transferred;
        IncomingHRDataHeaderLoc.Modify(false);
        HISMgt.InsertSAPProtocol('HRDATA', 0, 1, StrSubstNo('%1 Records created, %2 Records modified, %3 Records with Error', iCountNew, iCountUpdate, iCountError), IncomingHRDataHeaderEntryNoPar);  //dako++
    end;

    local procedure TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        EmployeeLoc: Record Employee;
        IncomingHRDataHeaderLoc: Record "Incoming HR Cockpit Data Hdr.";
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
        CalendarCodeSetupLoc: Record "KVSPSACalendar Code Setup";
        HRCockpitLoc: Record "KVSPSAHR Cockpit";
        DefDimLoc: Record "Default Dimension";
        GLSetupLoc: Record "General Ledger Setup";
        UserLoc: Record User;
        SAPSingleInstaceMgtLoc: Codeunit "HISSAP Single Instance Mgt";
        C_InsertError: Label 'Cannot insert Employee %1 in HR Cockpit.';
        RecIDLoc: RecordID;
    begin
        with IncomingHRDataLineLoc do begin
            Reset;
            SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
            if IsEmpty then begin
                HISMgt.InsertSAPProtocol('HRDATA', 0, 1, 'No incoming HR Data found', IncomingHRDataHeaderEntryNoPar);  //dako++
                exit;
            end else begin
                FINDSET(FALSE);
            end;
            SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(true);
            repeat
                // Employee already exist
                if EmployeeLoc.Get("Employee No.") then begin
                    if not HRCockpitLoc.Get("Employee No.") then begin
                        HRCockpitLoc.Init;
                        // HIS.DAKO++
                        HRCockpitLoc."First Name" := "First Name";
                        HRCockpitLoc."Last Name" := "Last Name";
                        // HIS.DAKO--
                        HRCockpitLoc.Validate("Employee No.", "Employee No.");
                        if not HRCockpitLoc.Insert(false) then begin
                            HRCockpitLoc.Get("Employee No.");
                        end;
                    end;
                    if Abbreviation <> '' then begin
                        HRCockpitLoc.Validate(Abbreviation, Abbreviation);
                    end;
                    if Sex <> Sex::" " then begin
                        HRCockpitLoc.Sex := Sex;
                    end;
                    if "First Name" <> '' then begin
                        HRCockpitLoc.Validate("First Name", "First Name");
                    end;
                    if "Last Name" <> '' then begin
                        HRCockpitLoc.Validate("Last Name", "Last Name");
                    end;
                    if Address <> '' then begin
                        HRCockpitLoc.Address := Address;
                    end;
                    if "Address 2" <> '' then begin
                        HRCockpitLoc."Address 2" := "Address 2";
                    end;
                    //HIS076.DAKO ++
                    HRCockpitLoc."Post Code" := "Post Code";
                    HRCockpitLoc.City := City;
                    // HIS076.DAKO--
                    if "Country/Region Code" <> '' then begin
                        HRCockpitLoc."Country/Region Code" := "Country/Region Code";
                    end;
                    if County <> '' then begin
                        CalendarCodeSetupLoc.SetRange("SAP Region Code", County);
                        if CalendarCodeSetupLoc.FindFirst then begin
                            if HRCockpitLoc."Base Calendar Code" <> CalendarCodeSetupLoc."Navision Calendar Code" then begin
                                HRCockpitLoc."Base Calendar Code" := CalendarCodeSetupLoc."Navision Calendar Code";
                            end;
                            if HRCockpitLoc."State No." <> CalendarCodeSetupLoc."TempVision Calendar Code" then begin
                                HRCockpitLoc."State No." := CalendarCodeSetupLoc."TempVision Calendar Code";
                            end;
                        end;
                    end;
                    if "Birth Date" <> 0D then begin
                        HRCockpitLoc."Birth Date" := "Birth Date";
                    end;
                    if "Employment Date" <> 0D then begin
                        HRCockpitLoc."Employment Date" := "Employment Date";
                    end;
                    if IBAN <> '' then begin
                        HRCockpitLoc.Validate(IBAN, IBAN);
                    end;
                    if "Bank Name" <> '' then begin
                        HRCockpitLoc."Bank Name" := "Bank Name";
                    end;
                    if "Inactive Date" <> 0D then begin
                        HRCockpitLoc."Inactive Date" := "Inactive Date";
                    end;
                    if "Cost Center Code" <> '' then begin
                        GLSetupLoc.Get;
                        ValidateCostCenter(IncomingHRDataLineLoc, HRCockpitLoc);
                    end;
                    HRCockpitLoc.Type := HRCockpitLoc.Type::Update;
                    HRCockpitLoc.Modify(true);
                    iCountUpdate += 1;  //dako++
                end else begin
                    // New Employee
                    HRCockpitLoc.Init;
                    SAPSingleInstaceMgtLoc.SetHideHRCockpitInsertConfirm(true);
                    HRCockpitLoc.Type := HRCockpitLoc.Type::New;
                    // HIS.DAKO++
                    HRCockpitLoc."First Name" := "First Name";
                    HRCockpitLoc."Last Name" := "Last Name";
                    // HIS.DAKO--
                    HRCockpitLoc.Validate("Employee No.", "Employee No.");
                    if not HRCockpitLoc.Insert(true) then begin
                        if not HRCockpitLoc.Get("Employee No.") then begin
                            RecIDLoc := "Record ID";
                            SetErrorMessages(RecIDLoc, IncomingHRDataLineLoc, "Line No.", StrSubstNo(C_InsertError, "Employee No."));
                            iCountError += 1;  //dako++
                        end;
                    end;
                    if Abbreviation <> '' then begin
                        HRCockpitLoc.Validate(Abbreviation, Abbreviation);
                    end;
                    if Sex <> Sex::" " then begin
                        HRCockpitLoc.Sex := Sex;
                    end;
                    if "First Name" <> '' then begin
                        HRCockpitLoc.Validate("First Name", "First Name");
                    end;
                    if "Last Name" <> '' then begin
                        HRCockpitLoc.Validate("Last Name", "Last Name");
                    end;
                    if Address <> '' then begin
                        HRCockpitLoc.Address := Address;
                    end;
                    if "Address 2" <> '' then begin
                        HRCockpitLoc."Address 2" := "Address 2";
                    end;
                    //IF City <> '' THEN BEGIN
                    //  HRCockpitLoc.VALIDATE(City,City);
                    //END;
                    if "Country/Region Code" <> '' then begin
                        HRCockpitLoc.Validate("Country/Region Code", "Country/Region Code");
                    end;
                    //IF "Post Code" <> '' THEN BEGIN
                    //  HRCockpitLoc.VALIDATE("Post Code","Post Code");
                    //END;
                    // HIS372.DAKO ++
                    HRCockpitLoc."Post Code" := "Post Code";
                    HRCockpitLoc.City := City;
                    // HIS372.DAKO-
                    if County <> '' then begin
                        CalendarCodeSetupLoc.SetRange("SAP Region Code", County);
                        if CalendarCodeSetupLoc.FindFirst then begin
                            if HRCockpitLoc."Base Calendar Code" <> CalendarCodeSetupLoc."Navision Calendar Code" then begin
                                HRCockpitLoc."Base Calendar Code" := CalendarCodeSetupLoc."Navision Calendar Code";
                            end;
                            if HRCockpitLoc."State No." <> CalendarCodeSetupLoc."TempVision Calendar Code" then begin
                                HRCockpitLoc."State No." := CalendarCodeSetupLoc."TempVision Calendar Code";
                            end;
                        end;
                    end;
                    if "Birth Date" <> 0D then begin
                        HRCockpitLoc."Birth Date" := "Birth Date";
                    end;
                    if "Employment Date" <> 0D then begin
                        HRCockpitLoc."Employment Date" := "Employment Date";
                    end;
                    if IBAN <> '' then begin
                        HRCockpitLoc.Validate(IBAN, IBAN);
                    end;
                    if "Bank Name" <> '' then begin
                        HRCockpitLoc."Bank Name" := "Bank Name";
                    end;
                    if "Inactive Date" <> 0D then begin
                        HRCockpitLoc."Inactive Date" := "Inactive Date";
                    end;
                    if "Cost Center Code" <> '' then begin
                        ValidateCostCenter(IncomingHRDataLineLoc, HRCockpitLoc);
                    end;
                    if not HRCockpitLoc.Modify(true) then begin
                        RecIDLoc := "Record ID";
                        SetErrorMessages(RecIDLoc, IncomingHRDataLineLoc, "Line No.", StrSubstNo(C_InsertError, "Employee No."));
                        iCountError += 1;  //dako++
                    end else
                        iCountNew += 1;  //dako++
                end;
            until Next = 0;
            IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
            if IncomingHRDataHeaderLoc.Status <> IncomingHRDataHeaderLoc.Status::Error then begin
                IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Transferred;
                IncomingHRDataHeaderLoc.Modify(false);
            end;
        end;
        SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(false);
        SAPSingleInstaceMgtLoc.SetHideHRCockpitInsertConfirm(false);
    end;

    internal procedure CheckHRData(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataHeaderLoc: Record "Incoming HR Cockpit Data Hdr.";
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
        RecordIDLoc: RecordID;
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.IsEmpty then begin
            exit;
        end;
        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataHeaderLoc.Status = IncomingHRDataHeaderLoc.Status::Transferred then begin
            Error(C_DataAlreadyTransferedErr);
        end;
        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataHeaderLoc.Status = IncomingHRDataHeaderLoc.Status::Ignored then begin
            IncomingHRDataHeaderLoc.TestField(Status, IncomingHRDataHeaderLoc.Status::Imported);
        end;

        Clear(RecordIDLoc);
        DeleteErrorMessages(RecordIDLoc, IncomingHRDataHeaderEntryNoPar);
        if not (CheckHRDataTableRel(IncomingHRDataHeaderEntryNoPar)) or not (CheckEmptyFields(IncomingHRDataHeaderEntryNoPar)) then begin
            IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
            IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Error;
            IncomingHRDataHeaderLoc.Modify(false);
            exit(false);
        end else begin
            IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
            IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Imported;
            IncomingHRDataHeaderLoc.Modify(false);
            exit(true);
        end;
    end;

    local procedure CheckHRDataTableRel(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
        GLSetupLoc: Record "General Ledger Setup";
        PostCodeLoc: Record "Post Code";
        RecordIDLoc: RecordID;
        RecordRefLoc: RecordRef;
        RecordRef2Loc: RecordRef;
        FieldRefLoc: FieldRef;
        FieldRef2Loc: FieldRef;
        ILoc: Integer;
        ReturnValueLoc: Boolean;
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataLineLoc.FINDSET(FALSE);
        GLSetupLoc.Get;
        ReturnValueLoc := CheckAccoutingUnit(IncomingHRDataLineLoc."Incoming Accounting Unit", IncomingHRDataLineLoc);
        repeat
            RecordIDLoc := IncomingHRDataLineLoc."Record ID";
            SetFieldNotoMapTransactionData;
            RecordRef2Loc.GetTable(IncomingHRDataLineLoc);
            if MaxArrayNoMappingFieldNo > 0 then begin
                for ILoc := 1 to MaxArrayNoMappingFieldNo do begin
                    if RecordRef2Loc.FieldExist(MappingFieldNo[ILoc]) then begin
                        FieldRef2Loc := RecordRef2Loc.Field(MappingFieldNo[ILoc]);
                        if Format(FieldRef2Loc.Value) <> '' then begin
                            case MappingFieldNo[ILoc] of
                                10:
                                    begin
                                        RecordRefLoc.Open(DATABASE::Employee);
                                        FieldRefLoc := RecordRefLoc.Field(1);
                                    end;
                                13:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Calendar Code Setup");
                                        FieldRefLoc := RecordRefLoc.Field(50200);
                                    end;
                                18:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Post Code");
                                        FieldRefLoc := RecordRefLoc.Field(1);
                                    end;
                                21:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Country/Region");
                                        FieldRefLoc := RecordRefLoc.Field(1);
                                    end;
                                29:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Dimension Value");
                                        FieldRefLoc := RecordRefLoc.Field(1);
                                        FieldRefLoc.SetRange(GLSetupLoc."Global Dimension 1 Code");
                                        FieldRefLoc := RecordRefLoc.Field(2);
                                    end;
                                else begin

                                end;
                            end;
                            FieldRefLoc.SetRange(FieldRef2Loc.Value);
                            if not RecordRefLoc.FindFirst then begin
                                if RecordRefLoc.Number = DATABASE::Employee then begin
                                    if FieldRefLoc.Number = 1 then begin
                                        IncomingHRDataLineLoc."New Employee" := true;
                                        IncomingHRDataLineLoc.Modify(false);
                                    end else begin
                                        if not IncomingHRDataLineLoc."New Employee" then begin
                                            SetErrorMessages(
                                              RecordIDLoc,
                                              IncomingHRDataLineLoc,
                                              IncomingHRDataLineLoc."Line No.",
                                            StrSubstNo(C_ValueExistErr, FieldRef2Loc.Value, FieldRef2Loc.Caption, RecordRefLoc.Caption));
                                            ReturnValueLoc := false;
                                        end;
                                    end;
                                end else begin
                                    SetErrorMessages(
                                      RecordIDLoc,
                                      IncomingHRDataLineLoc,
                                      IncomingHRDataLineLoc."Line No.",
                                    StrSubstNo(C_ValuenotExistsErr, FieldRef2Loc.Value, FieldRef2Loc.Caption, RecordRefLoc.Caption));
                                    ReturnValueLoc := false;
                                end;
                            end;
                            RecordRefLoc.Close;
                        end;
                    end;
                end;
            end;
            // Check Post Code
            // if post code not exist create it
            if not PostCodeLoc.Get(IncomingHRDataLineLoc."Post Code", IncomingHRDataLineLoc.City) then begin
                PostCodeLoc.Init;
                PostCodeLoc.Code := IncomingHRDataLineLoc."Post Code";
                PostCodeLoc.Validate(City, IncomingHRDataLineLoc.City);
                PostCodeLoc."Country/Region Code" := IncomingHRDataLineLoc."Country/Region Code";
                PostCodeLoc.Insert(false);
            end;
        until IncomingHRDataLineLoc.Next = 0;
        exit(ReturnValueLoc);
    end;

    local procedure CheckEmptyFields(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
        C_EmptyFieldError: Label 'The Field %1 cannot be empty.';
        RecIDLoc: RecordID;
        ReturnValueLoc: Boolean;
        C_InvalidEmailAddressErr: Label 'The email address "%1" is not valid.';
    begin
        ReturnValueLoc := true;
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataLineLoc.FINDSET(FALSE);
        with IncomingHRDataLineLoc do begin
            repeat
                RecIDLoc := "Record ID";
                if "Employee No." = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Employee No.")));
                    ReturnValueLoc := false;
                end;
                if Sex = Sex::" " then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption(Sex)));
                    ReturnValueLoc := false;
                end;
                if "First Name" = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("First Name")));
                    ReturnValueLoc := false
                end;
                if "Last Name" = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Last Name")));
                    ReturnValueLoc := false;
                end;
                if Address = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption(Address)));
                    ReturnValueLoc := false;
                end;
                if "Post Code" = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Post Code")));
                    ReturnValueLoc := false;
                end;
                if "Country/Region Code" = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Country/Region Code")));
                    ReturnValueLoc := false;
                end;
                if County = '' then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption(County)));
                    ReturnValueLoc := false;
                end;
                if "Birth Date" = 0D then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Birth Date")));
                    ReturnValueLoc := false
                end;
                if "Employment Date" = 0D then begin
                    SetErrorMessages(RecIDLoc,
                      IncomingHRDataLineLoc,
                      "Line No.",
                      StrSubstNo(C_EmptyFieldError, FieldCaption("Employment Date")));
                    ReturnValueLoc := false;
                end;
            until IncomingHRDataLineLoc.Next = 0;
        end;
        exit(ReturnValueLoc);
    end;

    local procedure TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        HRCockpitLoc: Record "KVSPSAHR Cockpit";
        IncomingHRCockpitDataLineLoc: Record "Incoming HR Cockpit Data Line";
        SAPSingleInstaceMgtLoc: Codeunit "HISSAP Single Instance Mgt";
    begin
        IncomingHRCockpitDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRCockpitDataLineLoc.SetRange("New Employee", false);
        if IncomingHRCockpitDataLineLoc.IsEmpty then begin
            exit;
        end else begin
            IncomingHRCockpitDataLineLoc.FINDSET(FALSE);
            SAPSingleInstaceMgtLoc.SetHideHRCockpitInsertConfirm(true);
            repeat
                HRCockpitLoc.Get(IncomingHRCockpitDataLineLoc."Employee No.");
                HRCockpitLoc.TransferData;
            until IncomingHRCockpitDataLineLoc.Next = 0;
        end;
        SAPSingleInstaceMgtLoc.SetHideHRCockpitInsertConfirm(false);
    end;

    local procedure SetFieldNotoMapTransactionData()
    begin
        MaxArrayNoMappingFieldNo := 0;
        InsertFieldNotoMap(10); // Employee No.
        InsertFieldNotoMap(13); // County
        // InsertFieldNotoMap(18); // Post Code
        InsertFieldNotoMap(21); // Country/Region Code
        InsertFieldNotoMap(29); // Cost Center Code
    end;

    local procedure InsertFieldNotoMap(InsertFiedlNoPar: Integer)
    begin
        MaxArrayNoMappingFieldNo += 1;
        MappingFieldNo[MaxArrayNoMappingFieldNo] := InsertFiedlNoPar;
    end;

    local procedure DeleteErrorMessages(RecordIDPar: RecordID; IncomingHRDataHeaderEntryNoPar: Integer)
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
        IncomingHRDataLineLoc: Record "Incoming HR Cockpit Data Line";
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.FindFirst then begin
            IncomingHRDataErrorLoc.Reset;
            if RecordIDPar.TableNo <> 0 then begin
                IncomingHRDataErrorLoc.SetRange("Record ID", RecordIDPar);
            end else begin
                IncomingHRDataErrorLoc.SetRange("Inc. HR Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
            end;
            if not IncomingHRDataErrorLoc.IsEmpty then begin
                IncomingHRDataErrorLoc.DeleteAll(false);
            end;
        end;
    end;

    local procedure SetErrorMessages(RecordIDPar: RecordID; IncomingHRDataLinePar: Record "Incoming HR Cockpit Data Line"; LineNoPar: Integer; ErrorTextPar: Text)
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
    begin
        IncomingHRDataErrorLoc.Init;
        IncomingHRDataErrorLoc."Record ID" := RecordIDPar;
        IncomingHRDataErrorLoc.Insert(true);
        IncomingHRDataErrorLoc."Inc. HR Data Header Entry No." := IncomingHRDataLinePar."Inc. G/L Data Header Entry No.";
        IncomingHRDataErrorLoc."Inc. HR Data Accounting Unit" := IncomingHRDataLinePar."Incoming Accounting Unit";
        IncomingHRDataErrorLoc."Inc. HR Data Line No." := IncomingHRDataLinePar."Line No.";
        IncomingHRDataErrorLoc."Line No." := LineNoPar;
        IncomingHRDataErrorLoc.SetErrorMessage(ErrorTextPar);
        IncomingHRDataErrorLoc.Modify(false);
    end;

    local procedure CheckAccoutingUnit(AccUnitPar: Code[10]; IncHRDataLinePar: Record "Incoming HR Cockpit Data Line"): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get;
        if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
            SetErrorMessages(IncHRDataLinePar.RecordId,
                             IncHRDataLinePar,
                             IncHRDataLinePar."Line No.",
                             StrSubstNo(C_AccUnitErr, IncHRDataLinePar."Incoming Accounting Unit", SAPInterfaceSetupLoc.TableCaption));
            exit(false);
        end;
        exit(true);
    end;

    internal procedure IgnoreErrorLog(var HRCockpitDataHdrVar: Record "Incoming HR Cockpit Data Hdr.")
    var
        HRDataErrorLogLoc: Record "HISIncoming HR Data Error Log";
    begin
        if HRCockpitDataHdrVar.Status = HRCockpitDataHdrVar.Status::Error then begin
            HRDataErrorLogLoc.SetRange("Inc. HR Data Header Entry No.", HRCockpitDataHdrVar."Entry No.");
            if not HRDataErrorLogLoc.IsEmpty then begin
                if Confirm(C_DeleteErrorLogConfirm, false) then begin
                    HRDataErrorLogLoc.DeleteAll(false);
                    HRCockpitDataHdrVar.Status := HRCockpitDataHdrVar.Status::Ignored;
                    HRCockpitDataHdrVar.Modify(true);
                end;
            end;
        end;
    end;

    local procedure ValidateCostCenter(var HRCockpitDataLineVar: Record "Incoming HR Cockpit Data Line"; var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        HRCockpitLoc: Record "KVSPSAHR Cockpit";
        DefDimLoc: Record "Default Dimension";
        GLSetupLoc: Record "General Ledger Setup";
        DimMgtLoc: Codeunit DimensionManagement;
    begin
        GLSetupLoc.Get;
        if DefDimLoc.Get(DATABASE::"KVSPSAHR Cockpit", HRCockpitDataLineVar."Employee No.", GLSetupLoc."Global Dimension 1 Code") then begin
            if DefDimLoc."Dimension Value Code" <> HRCockpitDataLineVar."Cost Center Code" then begin
                DimMgtLoc.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
                DimMgtLoc.SaveDefaultDim(DATABASE::"KVSPSAHR Cockpit", HRCockpitLoc."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
            end;
        end else begin
            DimMgtLoc.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
            DimMgtLoc.SaveDefaultDim(DATABASE::"KVSPSAHR Cockpit", HRCockpitLoc."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
        end;
    end;
    */
}

