codeunit 50200 "SAP Incoming HR Cockpit Data"
{
    trigger OnRun()
    var
        IncomingHRCockpitDataHdrLoc: Record HISSAPIncomingHRCockpitDataHdr;
    begin
        // Run Codeunit from Job Queue
        IncomingHRCockpitDataHdrLoc.SetRange(Status, IncomingHRCockpitDataHdrLoc.Status::Imported);
        if not IncomingHRCockpitDataHdrLoc.FindSet(false) then
            exit;
        repeat
            TransferData(IncomingHRCockpitDataHdrLoc."Entry No.");
        until IncomingHRCockpitDataHdrLoc.Next() = 0;
    end;

    var
        HISMgt: Codeunit "HIS Management";
        iCountError: Integer;
        iCountNew: Integer;
        iCountUpdate: Integer;
        MappingFieldNo: array[100] of Integer;
        MaxArrayNoMappingFieldNo: Integer;
        C_AccUnitErr: Label 'The imported accounting unit %1 does not equal the value in %2.';
        C_DataAlreadyTransferedErr: Label 'The record ist already transfered.';
        C_DeleteErrorLogConfirm: Label 'Should the existing errors be deleted? The data records cannot be transferred afterwards.';
        C_ValueExistErr: Label 'The value%1 of field %2 already exist in table%3!';
        C_ValuenotExistsErr: Label 'The value%1 of field %2 does not exist in table%3!';

    internal procedure CheckHRData(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataHeaderLoc: Record HISSAPIncomingHRCockpitDataHdr;
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        RecordIDLoc: RecordId;
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.IsEmpty then
            exit;
        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataHeaderLoc.Status = IncomingHRDataHeaderLoc.Status::Transferred then
            Error(C_DataAlreadyTransferedErr);
        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataHeaderLoc.Status = IncomingHRDataHeaderLoc.Status::Ignored then
            IncomingHRDataHeaderLoc.TestField(Status, IncomingHRDataHeaderLoc.Status::Imported);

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

    internal procedure IgnoreErrorLog(var HRCockpitDataHdrVar: Record HISSAPIncomingHRCockpitDataHdr)
    var
        HRDataErrorLogLoc: Record "HISIncoming HR Data Error Log";
    begin
        if HRCockpitDataHdrVar.Status = HRCockpitDataHdrVar.Status::Error then begin
            HRDataErrorLogLoc.SetRange("Inc. HR Data Header Entry No.", HRCockpitDataHdrVar."Entry No.");
            if not HRDataErrorLogLoc.IsEmpty then
                if Confirm(C_DeleteErrorLogConfirm, false) then begin
                    HRDataErrorLogLoc.DeleteAll(false);
                    HRCockpitDataHdrVar.Status := HRCockpitDataHdrVar.Status::Ignored;
                    HRCockpitDataHdrVar.Modify(true);
                end;
        end;
    end;

    internal procedure TransferData(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        IncomingHRDataHeaderLoc: Record HISSAPIncomingHRCockpitDataHdr;
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        ImportStatusLbl: Label '%1 Records created, %2 Records modified, %3 Records with Error';
    begin
        if IncomingHRDataHeaderEntryNoPar = 0 then
            exit;
        SAPInterfaceSetupLoc.Get();
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Processing, 'SAP Interface inactive', IncomingHRDataHeaderEntryNoPar);
            exit;
        end;

        SAPInterfaceSetupLoc.CheckInterfaceAdmin();

        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.IsEmpty then
            exit;

        if not CheckHRData(IncomingHRDataHeaderEntryNoPar) then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Processing, 'Check HR Data failed.', IncomingHRDataHeaderEntryNoPar);
            exit;
        end;
        TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar);
        TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar);

        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Transferred;
        IncomingHRDataHeaderLoc.Modify(false);
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Processing, StrSubstNo(ImportStatusLbl, iCountNew, iCountUpdate, iCountError), IncomingHRDataHeaderEntryNoPar);  //dako++
    end;

    local procedure CheckAccoutingUnit(AccUnitPar: Code[10]; IncHRDataLinePar: Record HISSAPIncomingHRCockpitDataLin): Boolean
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
    begin
        SAPInterfaceSetupLoc.Get();
        if SAPInterfaceSetupLoc."Accounting Unit" <> AccUnitPar then begin
            SetErrorMessages(IncHRDataLinePar.RecordId,
                             IncHRDataLinePar,
                             IncHRDataLinePar."Line No.",
                             StrSubstNo(C_AccUnitErr, IncHRDataLinePar."Incoming Accounting Unit", SAPInterfaceSetupLoc.TableCaption));
            exit(false);
        end;
        exit(true);
    end;

    local procedure CheckEmptyFields(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        RecIDLoc: RecordId;
        ReturnValueLoc: Boolean;
        C_EmptyFieldError: Label 'The Field %1 cannot be empty.';
    begin
        ReturnValueLoc := true;
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataLineLoc.FindSet(false);
        repeat
            RecIDLoc := IncomingHRDataLineLoc."Record ID";
            if IncomingHRDataLineLoc."Employee No." = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Employee No.")));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc.Sex = IncomingHRDataLineLoc.Sex::" " then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption(Sex)));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc."First Name" = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("First Name")));
                ReturnValueLoc := false
            end;
            if IncomingHRDataLineLoc."Last Name" = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Last Name")));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc.Address = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption(Address)));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc."Post Code" = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Post Code")));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc."Country/Region Code" = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Country/Region Code")));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc.County = '' then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption(County)));
                ReturnValueLoc := false;
            end;
            if IncomingHRDataLineLoc."Birth Date" = 0D then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Birth Date")));
                ReturnValueLoc := false
            end;
            if IncomingHRDataLineLoc."Employment Date" = 0D then begin
                SetErrorMessages(RecIDLoc,
                  IncomingHRDataLineLoc,
                  IncomingHRDataLineLoc."Line No.",
                  StrSubstNo(C_EmptyFieldError, IncomingHRDataLineLoc.FieldCaption("Employment Date")));
                ReturnValueLoc := false;
            end;
        until IncomingHRDataLineLoc.Next() = 0;
        exit(ReturnValueLoc);
    end;

    local procedure CheckHRDataTableRel(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        CountryRegion: Record "Country/Region";
        DimensionValue: Record "Dimension Value";
        Employee: Record Employee;
        GLSetupLoc: Record "General Ledger Setup";
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        KVSPSATVCalendarCodeSetup: Record KVSPSATVCalendarCodeSetup;
        PostCode: Record "Post Code";
        RecordIDLoc: RecordId;
        RecordRef2Loc: RecordRef;
        RecordRefLoc: RecordRef;
        FieldRef2Loc: FieldRef;
        FieldRefLoc: FieldRef;
        ReturnValueLoc: Boolean;
        ILoc: Integer;
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataLineLoc.FindSet(false);
        GLSetupLoc.Get();
        ReturnValueLoc := CheckAccoutingUnit(IncomingHRDataLineLoc."Incoming Accounting Unit", IncomingHRDataLineLoc);
        repeat
            RecordIDLoc := IncomingHRDataLineLoc."Record ID";
            SetFieldNotoMapTransactionData();
            RecordRef2Loc.GetTable(IncomingHRDataLineLoc);
            if MaxArrayNoMappingFieldNo > 0 then
                for ILoc := 1 to MaxArrayNoMappingFieldNo do
                    if RecordRef2Loc.FieldExist(MappingFieldNo[ILoc]) then begin
                        FieldRef2Loc := RecordRef2Loc.Field(MappingFieldNo[ILoc]);
                        if Format(FieldRef2Loc.Value) <> '' then begin
                            case MappingFieldNo[ILoc] of
                                10:
                                    begin
                                        RecordRefLoc.Open(Database::Employee);
                                        FieldRefLoc := RecordRefLoc.Field(Employee.FieldNo("No."));
                                    end;
                                13:
                                    begin
                                        RecordRefLoc.Open(Database::KVSPSATVCalendarCodeSetup);
                                        FieldRefLoc := RecordRefLoc.Field(KVSPSATVCalendarCodeSetup.FieldNo("HISSAP Region Code"));
                                    end;
                                18:
                                    begin
                                        RecordRefLoc.Open(Database::"Post Code");
                                        FieldRefLoc := RecordRefLoc.Field(PostCode.FieldNo(Code));
                                    end;
                                21:
                                    begin
                                        RecordRefLoc.Open(Database::"Country/Region");
                                        FieldRefLoc := RecordRefLoc.Field(CountryRegion.FieldNo(Code));
                                    end;
                                29:
                                    begin
                                        RecordRefLoc.Open(Database::"Dimension Value");
                                        FieldRefLoc := RecordRefLoc.Field(DimensionValue.FieldNo("Dimension Code"));
                                        FieldRefLoc.SetRange(GLSetupLoc."Global Dimension 1 Code");
                                        FieldRefLoc := RecordRefLoc.Field(DimensionValue.FieldNo(Code));
                                    end;
                                else
                                    ;
                            end;
                            FieldRefLoc.SetRange(FieldRef2Loc.Value);
                            if not RecordRefLoc.FindFirst() then
                                if RecordRefLoc.Number = Database::Employee then begin
                                    if FieldRefLoc.Number = 1 then begin
                                        IncomingHRDataLineLoc."New Employee" := true;
                                        IncomingHRDataLineLoc.Modify(false);
                                    end else
                                        if not IncomingHRDataLineLoc."New Employee" then begin
                                            SetErrorMessages(
                                              RecordIDLoc,
                                              IncomingHRDataLineLoc,
                                              IncomingHRDataLineLoc."Line No.",
                                            StrSubstNo(C_ValueExistErr, FieldRef2Loc.Value, FieldRef2Loc.Caption, RecordRefLoc.Caption));
                                            ReturnValueLoc := false;
                                        end;
                                end else begin
                                    SetErrorMessages(
                                      RecordIDLoc,
                                      IncomingHRDataLineLoc,
                                      IncomingHRDataLineLoc."Line No.",
                                    StrSubstNo(C_ValuenotExistsErr, FieldRef2Loc.Value, FieldRef2Loc.Caption, RecordRefLoc.Caption));
                                    ReturnValueLoc := false;
                                end;
                            RecordRefLoc.Close();
                        end;
                    end;
            CreateNewPostCode(IncomingHRDataLineLoc);
        until IncomingHRDataLineLoc.Next() = 0;
        exit(ReturnValueLoc);
    end;

    local procedure CreateNewPostCode(var SAPIncomingHRCockpitDataLine: Record HISSAPIncomingHRCockpitDataLin)
    var
        PostCode: Record "Post Code";
    begin
        if not PostCode.Get(SAPIncomingHRCockpitDataLine."Post Code", SAPIncomingHRCockpitDataLine.City) then begin
            PostCode.Init();
            PostCode.Code := SAPIncomingHRCockpitDataLine."Post Code";
            PostCode.Validate(City, SAPIncomingHRCockpitDataLine.City);
            PostCode."Country/Region Code" := SAPIncomingHRCockpitDataLine."Country/Region Code";
            PostCode.Insert(false);
        end;
    end;

    local procedure DeleteErrorMessages(RecordIDPar: RecordId; IncomingHRDataHeaderEntryNoPar: Integer)
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
    begin
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if not IncomingHRDataLineLoc.IsEmpty then begin
            IncomingHRDataErrorLoc.Reset();
            if RecordIDPar.TableNo <> 0 then
                IncomingHRDataErrorLoc.SetRange("Record ID", RecordIDPar)
            else
                IncomingHRDataErrorLoc.SetRange("Inc. HR Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
            if not IncomingHRDataErrorLoc.IsEmpty then
                IncomingHRDataErrorLoc.DeleteAll(false);
        end;
    end;

    local procedure InsertFieldNotoMap(InsertFiedlNoPar: Integer)
    begin
        MaxArrayNoMappingFieldNo += 1;
        MappingFieldNo[MaxArrayNoMappingFieldNo] := InsertFiedlNoPar;
    end;

    local procedure SetErrorMessages(RecordIDPar: RecordId; IncomingHRDataLinePar: Record HISSAPIncomingHRCockpitDataLin; LineNoPar: Integer; ErrorTextPar: Text)
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
    begin
        IncomingHRDataErrorLoc.Init();
        IncomingHRDataErrorLoc."Record ID" := RecordIDPar;
        IncomingHRDataErrorLoc.Insert(true);
        IncomingHRDataErrorLoc."Inc. HR Data Header Entry No." := IncomingHRDataLinePar."Inc. G/L Data Header Entry No.";
        IncomingHRDataErrorLoc."Inc. HR Data Accounting Unit" := IncomingHRDataLinePar."Incoming Accounting Unit";
        IncomingHRDataErrorLoc."Inc. HR Data Line No." := IncomingHRDataLinePar."Line No.";
        IncomingHRDataErrorLoc."Line No." := LineNoPar;
        IncomingHRDataErrorLoc.SetErrorMessage(ErrorTextPar);
        IncomingHRDataErrorLoc.Modify(false);
    end;

    local procedure SetFieldNotoMapTransactionData()
    var
        SAPIncomingHRCockpitDataLin: Record HISSAPIncomingHRCockpitDataLin;
    begin
        MaxArrayNoMappingFieldNo := 0;
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.FieldNo("Employee No.")); // Employee No.
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.FieldNo(County)); // County
        // InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.Fieldno("Post Code");
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.FieldNo("Country/Region Code")); // Country/Region Code
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.FieldNo("Cost Center Code")); // Cost Center Code
    end;

    local procedure TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        Employee: Record Employee;
        GeneralLedgerSetup: Record "General Ledger Setup";
        SAPIncomingHRCockpitDataHdr: Record HISSAPIncomingHRCockpitDataHdr;
        SAPIncomingHRCockpitDataLine: Record HISSAPIncomingHRCockpitDataLin;
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        KVSPSATVCalendarCodeSetup: Record KVSPSATVCalendarCodeSetup;
        SAPSingleInstaceMgtLoc: Codeunit "HISSAP Single Instance Mgt";
        RecIDLoc: RecordId;
        C_InsertError: Label 'Cannot insert Employee %1 in HR Cockpit.';
    begin
        SAPIncomingHRCockpitDataLine.Reset();
        SAPIncomingHRCockpitDataLine.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if SAPIncomingHRCockpitDataLine.IsEmpty then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Processing, 'No incoming HR Data found', IncomingHRDataHeaderEntryNoPar);  //dako++
            exit;
        end else
            SAPIncomingHRCockpitDataLine.FindSet(false);
        SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(true);
        repeat
            // Employee already exist
            if Employee.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                if not KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                    KVSPSAHRCockpit.Init();
                    KVSPSAHRCockpit."First Name" := SAPIncomingHRCockpitDataLine."First Name";
                    KVSPSAHRCockpit."Last Name" := SAPIncomingHRCockpitDataLine."Last Name";
                    KVSPSAHRCockpit.Validate("Employee No.", SAPIncomingHRCockpitDataLine."Employee No.");
                    if not KVSPSAHRCockpit.Insert(false) then
                        KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.");
                end;
                if SAPIncomingHRCockpitDataLine.Abbreviation <> '' then
                    KVSPSAHRCockpit.Validate(Abbreviation, SAPIncomingHRCockpitDataLine.Abbreviation);
                if SAPIncomingHRCockpitDataLine.Sex <> SAPIncomingHRCockpitDataLine.Sex::" " then
                    KVSPSAHRCockpit.Gender := SAPIncomingHRCockpitDataLine.Sex;
                if SAPIncomingHRCockpitDataLine."First Name" <> '' then
                    KVSPSAHRCockpit.Validate("First Name", SAPIncomingHRCockpitDataLine."First Name");
                if SAPIncomingHRCockpitDataLine."Last Name" <> '' then
                    KVSPSAHRCockpit.Validate("Last Name", SAPIncomingHRCockpitDataLine."Last Name");
                if SAPIncomingHRCockpitDataLine.Address <> '' then
                    KVSPSAHRCockpit.Address := SAPIncomingHRCockpitDataLine.Address;
                if SAPIncomingHRCockpitDataLine."Address 2" <> '' then
                    KVSPSAHRCockpit."Address 2" := SAPIncomingHRCockpitDataLine."Address 2";
                KVSPSAHRCockpit."Post Code" := SAPIncomingHRCockpitDataLine."Post Code";
                KVSPSAHRCockpit.City := SAPIncomingHRCockpitDataLine.City;
                if SAPIncomingHRCockpitDataLine."Country/Region Code" <> '' then
                    KVSPSAHRCockpit."Country/Region Code" := SAPIncomingHRCockpitDataLine."Country/Region Code";
                if SAPIncomingHRCockpitDataLine.County <> '' then begin
                    KVSPSATVCalendarCodeSetup.SetRange("HISSAP Region Code", SAPIncomingHRCockpitDataLine.County);
                    if KVSPSATVCalendarCodeSetup.FindFirst() then begin
                        if KVSPSAHRCockpit."Base Calendar Code" <> KVSPSATVCalendarCodeSetup."Navision Calendar Code" then
                            KVSPSAHRCockpit."Base Calendar Code" := KVSPSATVCalendarCodeSetup."Navision Calendar Code";
                        if KVSPSAHRCockpit."KVSPSATVStateNo." <> KVSPSATVCalendarCodeSetup."TempVision Calendar Code" then
                            KVSPSAHRCockpit."KVSPSATVStateNo." := KVSPSATVCalendarCodeSetup."TempVision Calendar Code";
                    end;
                end;
                if SAPIncomingHRCockpitDataLine."Birth Date" <> 0D then
                    KVSPSAHRCockpit."Birth Date" := SAPIncomingHRCockpitDataLine."Birth Date";
                if SAPIncomingHRCockpitDataLine."Employment Date" <> 0D then
                    KVSPSAHRCockpit."Employment Date" := SAPIncomingHRCockpitDataLine."Employment Date";
                if SAPIncomingHRCockpitDataLine.IBAN <> '' then
                    KVSPSAHRCockpit.Validate("KVSPSATC IBAN", SAPIncomingHRCockpitDataLine.IBAN);
                if SAPIncomingHRCockpitDataLine."Bank Name" <> '' then
                    KVSPSAHRCockpit."KVSPSATC Bank Name" := SAPIncomingHRCockpitDataLine."Bank Name";
                if SAPIncomingHRCockpitDataLine."Inactive Date" <> 0D then
                    KVSPSAHRCockpit."Inactive Date" := SAPIncomingHRCockpitDataLine."Inactive Date";
                if SAPIncomingHRCockpitDataLine."Cost Center Code" <> '' then begin
                    GeneralLedgerSetup.Get();
                    ValidateCostCenter(SAPIncomingHRCockpitDataLine);
                end;
                KVSPSAHRCockpit.Type := KVSPSAHRCockpit.Type::Update;
                KVSPSAHRCockpit.Modify(true);
                iCountUpdate += 1;
            end else begin
                // New Employee
                KVSPSAHRCockpit.Init();

                KVSPSAHRCockpit.SetInsertFromSAP(true);
                KVSPSAHRCockpit.SetSkipConfirmationOnInsert(true);
                KVSPSAHRCockpit.Type := KVSPSAHRCockpit.Type::New;

                KVSPSAHRCockpit."First Name" := SAPIncomingHRCockpitDataLine."First Name";
                KVSPSAHRCockpit."Last Name" := SAPIncomingHRCockpitDataLine."Last Name";
                KVSPSAHRCockpit.Validate("Employee No.", SAPIncomingHRCockpitDataLine."Employee No.");
                if not KVSPSAHRCockpit.Insert(true) then
                    if not KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                        RecIDLoc := SAPIncomingHRCockpitDataLine."Record ID";
                        SetErrorMessages(RecIDLoc, SAPIncomingHRCockpitDataLine, SAPIncomingHRCockpitDataLine."Line No.", StrSubstNo(C_InsertError, SAPIncomingHRCockpitDataLine."Employee No."));
                        iCountError += 1;
                    end;
                if SAPIncomingHRCockpitDataLine.Abbreviation <> '' then
                    KVSPSAHRCockpit.Validate(Abbreviation, SAPIncomingHRCockpitDataLine.Abbreviation);
                if SAPIncomingHRCockpitDataLine.Sex <> SAPIncomingHRCockpitDataLine.Sex::" " then
                    KVSPSAHRCockpit.Gender := SAPIncomingHRCockpitDataLine.Sex;
                if SAPIncomingHRCockpitDataLine."First Name" <> '' then
                    KVSPSAHRCockpit.Validate("First Name", SAPIncomingHRCockpitDataLine."First Name");
                if SAPIncomingHRCockpitDataLine."Last Name" <> '' then
                    KVSPSAHRCockpit.Validate("Last Name", SAPIncomingHRCockpitDataLine."Last Name");
                if SAPIncomingHRCockpitDataLine.Address <> '' then
                    KVSPSAHRCockpit.Address := SAPIncomingHRCockpitDataLine.Address;
                if SAPIncomingHRCockpitDataLine."Address 2" <> '' then
                    KVSPSAHRCockpit."Address 2" := SAPIncomingHRCockpitDataLine."Address 2";
                if SAPIncomingHRCockpitDataLine."Country/Region Code" <> '' then
                    KVSPSAHRCockpit.Validate("Country/Region Code", SAPIncomingHRCockpitDataLine."Country/Region Code");
                KVSPSAHRCockpit."Post Code" := SAPIncomingHRCockpitDataLine."Post Code";
                KVSPSAHRCockpit.City := SAPIncomingHRCockpitDataLine.City;

                if SAPIncomingHRCockpitDataLine.County <> '' then begin
                    KVSPSATVCalendarCodeSetup.SetRange("HISSAP Region Code", SAPIncomingHRCockpitDataLine.County);
                    if KVSPSATVCalendarCodeSetup.FindFirst() then begin
                        if KVSPSAHRCockpit."Base Calendar Code" <> KVSPSATVCalendarCodeSetup."Navision Calendar Code" then
                            KVSPSAHRCockpit."Base Calendar Code" := KVSPSATVCalendarCodeSetup."Navision Calendar Code";
                        if KVSPSAHRCockpit."KVSPSATVStateNo." <> KVSPSATVCalendarCodeSetup."TempVision Calendar Code" then
                            KVSPSAHRCockpit."KVSPSATVStateNo." := KVSPSATVCalendarCodeSetup."TempVision Calendar Code";
                    end;
                end;
                if SAPIncomingHRCockpitDataLine."Birth Date" <> 0D then
                    KVSPSAHRCockpit."Birth Date" := SAPIncomingHRCockpitDataLine."Birth Date";
                if SAPIncomingHRCockpitDataLine."Employment Date" <> 0D then
                    KVSPSAHRCockpit."Employment Date" := SAPIncomingHRCockpitDataLine."Employment Date";
                if SAPIncomingHRCockpitDataLine.IBAN <> '' then
                    KVSPSAHRCockpit.Validate("KVSPSATC IBAN", SAPIncomingHRCockpitDataLine.IBAN);
                if SAPIncomingHRCockpitDataLine."Bank Name" <> '' then
                    KVSPSAHRCockpit."KVSPSATC Bank Name" := SAPIncomingHRCockpitDataLine."Bank Name";
                if SAPIncomingHRCockpitDataLine."Inactive Date" <> 0D then
                    KVSPSAHRCockpit."Inactive Date" := SAPIncomingHRCockpitDataLine."Inactive Date";
                if SAPIncomingHRCockpitDataLine."Cost Center Code" <> '' then
                    ValidateCostCenter(SAPIncomingHRCockpitDataLine);
                if not KVSPSAHRCockpit.Modify(true) then begin
                    RecIDLoc := SAPIncomingHRCockpitDataLine."Record ID";
                    SetErrorMessages(RecIDLoc, SAPIncomingHRCockpitDataLine, SAPIncomingHRCockpitDataLine."Line No.", StrSubstNo(C_InsertError, SAPIncomingHRCockpitDataLine."Employee No."));
                    iCountError += 1;
                end else
                    iCountNew += 1;
            end;
        until SAPIncomingHRCockpitDataLine.Next() = 0;
        SAPIncomingHRCockpitDataHdr.Get(IncomingHRDataHeaderEntryNoPar);
        if SAPIncomingHRCockpitDataHdr.Status <> SAPIncomingHRCockpitDataHdr.Status::Error then begin
            SAPIncomingHRCockpitDataHdr.Status := SAPIncomingHRCockpitDataHdr.Status::Transferred;
            SAPIncomingHRCockpitDataHdr.Modify(false);
        end;
        SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(false);
    end;

    local procedure TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        SAPIncomingHRCockpitDataLin: Record HISSAPIncomingHRCockpitDataLin;
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
    begin
        SAPIncomingHRCockpitDataLin.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        SAPIncomingHRCockpitDataLin.SetRange("New Employee", false);
        if SAPIncomingHRCockpitDataLin.IsEmpty then
            exit
        else begin
            SAPIncomingHRCockpitDataLin.FindSet(false);
            repeat
                KVSPSAHRCockpit.SetInsertFromSAP(true);
                KVSPSAHRCockpit.SetSkipConfirmationOnInsert(true);
                KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLin."Employee No.");
                KVSPSAHRCockpit.TransferData();
            until SAPIncomingHRCockpitDataLin.Next() = 0;
        end;
    end;

    local procedure ValidateCostCenter(var HRCockpitDataLineVar: Record HISSAPIncomingHRCockpitDataLin)
    var
        DefaultDimension: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        GeneralLedgerSetup.Get();
        if DefaultDimension.Get(Database::"KVSPSAHR Cockpit", HRCockpitDataLineVar."Employee No.", GeneralLedgerSetup."Global Dimension 1 Code") then begin
            if DefaultDimension."Dimension Value Code" <> HRCockpitDataLineVar."Cost Center Code" then begin
                DimensionManagement.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
                DimensionManagement.SaveDefaultDim(Database::"KVSPSAHR Cockpit", KVSPSAHRCockpit."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
            end;
        end else begin
            DimensionManagement.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
            DimensionManagement.SaveDefaultDim(Database::"KVSPSAHR Cockpit", KVSPSAHRCockpit."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnBeforeConfirmStartUpdate, '', false, false)]
    local procedure MyProcedure(var HRCockpit: Record "KVSPSAHR Cockpit"; var StartUpdate: Boolean; var IsHandled: Boolean)
    begin
        if not GuiAllowed then begin
            StartUpdate := true;
            IsHandled := true;
        end;

    end;
}
