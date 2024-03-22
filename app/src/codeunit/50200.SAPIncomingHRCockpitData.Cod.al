codeunit 50200 "SAP Incoming HR Cockpit Data"
{
    trigger OnRun()
    var
        IncomingHRCockpitDataHdrLoc: Record HISSAPIncomingHRCockpitDataHdr;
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
        IncomingHRDataHeaderLoc: Record HISSAPIncomingHRCockpitDataHdr;
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        UserSetupLoc: Record "User Setup";
    begin
        if IncomingHRDataHeaderEntryNoPar = 0 then begin
            exit;
        end;
        SAPInterfaceSetupLoc.Get;
        if not SAPInterfaceSetupLoc."SAP Interface active" then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, enum::HISSAPActionType::Processing, 'SAP Interface inactive', IncomingHRDataHeaderEntryNoPar);
            exit;
        end;

        UserSetupLoc.Get(UserId);
        UserSetupLoc.TestField("HISSAP Interface Administrator", true);

        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if IncomingHRDataLineLoc.IsEmpty then begin
            exit;
        end;

        if not CheckHRData(IncomingHRDataHeaderEntryNoPar) then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, enum::HISSAPActionType::Processing, 'Check HR Data failed.', IncomingHRDataHeaderEntryNoPar);
            exit;
        end;
        TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar);
        TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar);

        IncomingHRDataHeaderLoc.Get(IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataHeaderLoc.Status := IncomingHRDataHeaderLoc.Status::Transferred;
        IncomingHRDataHeaderLoc.Modify(false);
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, enum::HISSAPActionType::Processing, StrSubstNo('%1 Records created, %2 Records modified, %3 Records with Error', iCountNew, iCountUpdate, iCountError), IncomingHRDataHeaderEntryNoPar);  //dako++
    end;

    local procedure TransferHRDataToCockpit(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        Employee: Record Employee;
        SAPIncomingHRCockpitDataHdr: Record HISSAPIncomingHRCockpitDataHdr;
        SAPIncomingHRCockpitDataLine: Record HISSAPIncomingHRCockpitDataLin;
        KVSPSATVCalendarCodeSetup: Record "KVSPSATVCalendarCodeSetup";
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        DefaultDimnension: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
        UserLoc: Record User;
        SAPSingleInstaceMgtLoc: Codeunit "HISSAP Single Instance Mgt";
        C_InsertError: Label 'Cannot insert Employee %1 in HR Cockpit.';
        RecIDLoc: RecordID;
    begin
        SAPIncomingHRCockpitDataLine.Reset;
        SAPIncomingHRCockpitDataLine.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        if SAPIncomingHRCockpitDataLine.IsEmpty then begin
            HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, enum::HISSAPActionType::Processing, 'No incoming HR Data found', IncomingHRDataHeaderEntryNoPar);  //dako++
            exit;
        end else begin
            SAPIncomingHRCockpitDataLine.FINDSET(FALSE);
        end;
        SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(true);
        repeat
            // Employee already exist
            if Employee.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                if not KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                    KVSPSAHRCockpit.Init;
                    KVSPSAHRCockpit."First Name" := SAPIncomingHRCockpitDataLine."First Name";
                    KVSPSAHRCockpit."Last Name" := SAPIncomingHRCockpitDataLine."Last Name";
                    KVSPSAHRCockpit.Validate("Employee No.", SAPIncomingHRCockpitDataLine."Employee No.");
                    if not KVSPSAHRCockpit.Insert(false) then begin
                        KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.");
                    end;
                end;
                if SAPIncomingHRCockpitDataLine.Abbreviation <> '' then begin
                    KVSPSAHRCockpit.Validate(Abbreviation, SAPIncomingHRCockpitDataLine.Abbreviation);
                end;
                if SAPIncomingHRCockpitDataLine.Sex <> SAPIncomingHRCockpitDataLine.Sex::" " then begin
                    KVSPSAHRCockpit.Gender := SAPIncomingHRCockpitDataLine.Sex;
                end;
                if SAPIncomingHRCockpitDataLine."First Name" <> '' then begin
                    KVSPSAHRCockpit.Validate("First Name", SAPIncomingHRCockpitDataLine."First Name");
                end;
                if SAPIncomingHRCockpitDataLine."Last Name" <> '' then begin
                    KVSPSAHRCockpit.Validate("Last Name", SAPIncomingHRCockpitDataLine."Last Name");
                end;
                if SAPIncomingHRCockpitDataLine.Address <> '' then begin
                    KVSPSAHRCockpit.Address := SAPIncomingHRCockpitDataLine.Address;
                end;
                if SAPIncomingHRCockpitDataLine."Address 2" <> '' then begin
                    KVSPSAHRCockpit."Address 2" := SAPIncomingHRCockpitDataLine."Address 2";
                end;
                KVSPSAHRCockpit."Post Code" := SAPIncomingHRCockpitDataLine."Post Code";
                KVSPSAHRCockpit.City := SAPIncomingHRCockpitDataLine.City;
                if SAPIncomingHRCockpitDataLine."Country/Region Code" <> '' then begin
                    KVSPSAHRCockpit."Country/Region Code" := SAPIncomingHRCockpitDataLine."Country/Region Code";
                end;
                if SAPIncomingHRCockpitDataLine.County <> '' then begin
                    KVSPSATVCalendarCodeSetup.SetRange("HISSAP Region Code", SAPIncomingHRCockpitDataLine.County);
                    if KVSPSATVCalendarCodeSetup.FindFirst then begin
                        if KVSPSAHRCockpit."Base Calendar Code" <> KVSPSATVCalendarCodeSetup."Navision Calendar Code" then begin
                            KVSPSAHRCockpit."Base Calendar Code" := KVSPSATVCalendarCodeSetup."Navision Calendar Code";
                        end;
                        if KVSPSAHRCockpit."KVSPSATVStateNo." <> KVSPSATVCalendarCodeSetup."TempVision Calendar Code" then begin
                            KVSPSAHRCockpit."KVSPSATVStateNo." := KVSPSATVCalendarCodeSetup."TempVision Calendar Code";
                        end;
                    end;
                end;
                if SAPIncomingHRCockpitDataLine."Birth Date" <> 0D then begin
                    KVSPSAHRCockpit."Birth Date" := SAPIncomingHRCockpitDataLine."Birth Date";
                end;
                if SAPIncomingHRCockpitDataLine."Employment Date" <> 0D then begin
                    KVSPSAHRCockpit."Employment Date" := SAPIncomingHRCockpitDataLine."Employment Date";
                end;
                if SAPIncomingHRCockpitDataLine.IBAN <> '' then begin
                    KVSPSAHRCockpit.Validate("KVSPSATC IBAN", SAPIncomingHRCockpitDataLine.IBAN);
                end;
                if SAPIncomingHRCockpitDataLine."Bank Name" <> '' then begin
                    KVSPSAHRCockpit."KVSPSATC Bank Name" := SAPIncomingHRCockpitDataLine."Bank Name";
                end;
                if SAPIncomingHRCockpitDataLine."Inactive Date" <> 0D then begin
                    KVSPSAHRCockpit."Inactive Date" := SAPIncomingHRCockpitDataLine."Inactive Date";
                end;
                if SAPIncomingHRCockpitDataLine."Cost Center Code" <> '' then begin
                    GeneralLedgerSetup.Get;
                    ValidateCostCenter(SAPIncomingHRCockpitDataLine, KVSPSAHRCockpit);
                end;
                KVSPSAHRCockpit.Type := KVSPSAHRCockpit.Type::Update;
                KVSPSAHRCockpit.Modify(true);
                iCountUpdate += 1;
            end else begin
                // New Employee
                KVSPSAHRCockpit.Init;

                KVSPSAHRCockpit.SetInsertFromSAP(true);
                KVSPSAHRCockpit.SetSkipConfirmationOnInsert(true);
                KVSPSAHRCockpit.Type := KVSPSAHRCockpit.Type::New;

                KVSPSAHRCockpit."First Name" := SAPIncomingHRCockpitDataLine."First Name";
                KVSPSAHRCockpit."Last Name" := SAPIncomingHRCockpitDataLine."Last Name";
                KVSPSAHRCockpit.Validate("Employee No.", SAPIncomingHRCockpitDataLine."Employee No.");
                if not KVSPSAHRCockpit.Insert(true) then begin
                    if not KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLine."Employee No.") then begin
                        RecIDLoc := SAPIncomingHRCockpitDataLine."Record ID";
                        SetErrorMessages(RecIDLoc, SAPIncomingHRCockpitDataLine, SAPIncomingHRCockpitDataLine."Line No.", StrSubstNo(C_InsertError, SAPIncomingHRCockpitDataLine."Employee No."));
                        iCountError += 1;
                    end;
                end;
                if SAPIncomingHRCockpitDataLine.Abbreviation <> '' then begin
                    KVSPSAHRCockpit.Validate(Abbreviation, SAPIncomingHRCockpitDataLine.Abbreviation);
                end;
                if SAPIncomingHRCockpitDataLine.Sex <> SAPIncomingHRCockpitDataLine.Sex::" " then begin
                    KVSPSAHRCockpit.Gender := SAPIncomingHRCockpitDataLine.Sex;
                end;
                if SAPIncomingHRCockpitDataLine."First Name" <> '' then begin
                    KVSPSAHRCockpit.Validate("First Name", SAPIncomingHRCockpitDataLine."First Name");
                end;
                if SAPIncomingHRCockpitDataLine."Last Name" <> '' then begin
                    KVSPSAHRCockpit.Validate("Last Name", SAPIncomingHRCockpitDataLine."Last Name");
                end;
                if SAPIncomingHRCockpitDataLine.Address <> '' then begin
                    KVSPSAHRCockpit.Address := SAPIncomingHRCockpitDataLine.Address;
                end;
                if SAPIncomingHRCockpitDataLine."Address 2" <> '' then begin
                    KVSPSAHRCockpit."Address 2" := SAPIncomingHRCockpitDataLine."Address 2";
                end;
                if SAPIncomingHRCockpitDataLine."Country/Region Code" <> '' then begin
                    KVSPSAHRCockpit.Validate("Country/Region Code", SAPIncomingHRCockpitDataLine."Country/Region Code");
                end;
                KVSPSAHRCockpit."Post Code" := SAPIncomingHRCockpitDataLine."Post Code";
                KVSPSAHRCockpit.City := SAPIncomingHRCockpitDataLine.City;

                if SAPIncomingHRCockpitDataLine.County <> '' then begin
                    KVSPSATVCalendarCodeSetup.SetRange("HISSAP Region Code", SAPIncomingHRCockpitDataLine.County);
                    if KVSPSATVCalendarCodeSetup.FindFirst then begin
                        if KVSPSAHRCockpit."Base Calendar Code" <> KVSPSATVCalendarCodeSetup."Navision Calendar Code" then begin
                            KVSPSAHRCockpit."Base Calendar Code" := KVSPSATVCalendarCodeSetup."Navision Calendar Code";
                        end;
                        if KVSPSAHRCockpit."KVSPSATVStateNo." <> KVSPSATVCalendarCodeSetup."TempVision Calendar Code" then begin
                            KVSPSAHRCockpit."KVSPSATVStateNo." := KVSPSATVCalendarCodeSetup."TempVision Calendar Code";
                        end;
                    end;
                end;
                if SAPIncomingHRCockpitDataLine."Birth Date" <> 0D then begin
                    KVSPSAHRCockpit."Birth Date" := SAPIncomingHRCockpitDataLine."Birth Date";
                end;
                if SAPIncomingHRCockpitDataLine."Employment Date" <> 0D then begin
                    KVSPSAHRCockpit."Employment Date" := SAPIncomingHRCockpitDataLine."Employment Date";
                end;
                if SAPIncomingHRCockpitDataLine.IBAN <> '' then begin
                    KVSPSAHRCockpit.Validate("KVSPSATC IBAN", SAPIncomingHRCockpitDataLine.IBAN);
                end;
                if SAPIncomingHRCockpitDataLine."Bank Name" <> '' then begin
                    KVSPSAHRCockpit."KVSPSATC Bank Name" := SAPIncomingHRCockpitDataLine."Bank Name";
                end;
                if SAPIncomingHRCockpitDataLine."Inactive Date" <> 0D then begin
                    KVSPSAHRCockpit."Inactive Date" := SAPIncomingHRCockpitDataLine."Inactive Date";
                end;
                if SAPIncomingHRCockpitDataLine."Cost Center Code" <> '' then begin
                    ValidateCostCenter(SAPIncomingHRCockpitDataLine, KVSPSAHRCockpit);
                end;
                if not KVSPSAHRCockpit.Modify(true) then begin
                    RecIDLoc := SAPIncomingHRCockpitDataLine."Record ID";
                    SetErrorMessages(RecIDLoc, SAPIncomingHRCockpitDataLine, SAPIncomingHRCockpitDataLine."Line No.", StrSubstNo(C_InsertError, SAPIncomingHRCockpitDataLine."Employee No."));
                    iCountError += 1;
                end else
                    iCountNew += 1;
            end;
        until SAPIncomingHRCockpitDataLine.Next = 0;
        SAPIncomingHRCockpitDataHdr.Get(IncomingHRDataHeaderEntryNoPar);
        if SAPIncomingHRCockpitDataHdr.Status <> SAPIncomingHRCockpitDataHdr.Status::Error then begin
            SAPIncomingHRCockpitDataHdr.Status := SAPIncomingHRCockpitDataHdr.Status::Transferred;
            SAPIncomingHRCockpitDataHdr.Modify(false);
        end;
        SAPSingleInstaceMgtLoc.SetHideDialogForIBANCheck(false);
    end;

    internal procedure CheckHRData(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataHeaderLoc: Record HISSAPIncomingHRCockpitDataHdr;
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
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
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        GLSetupLoc: Record "General Ledger Setup";
        PostCode: Record "Post Code";
        KVSPSATVCalendarCodeSetup: Record KVSPSATVCalendarCodeSetup;
        Employee: Record Employee;
        CountryRegion: Record "Country/Region";
        DimensionValue: Record "Dimension Value";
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
                                        FieldRefLoc := RecordRefLoc.Field(Employee.fieldno("No."));
                                    end;
                                13:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"KVSPSATVCalendarCodeSetup");
                                        FieldRefLoc := RecordRefLoc.Field(KVSPSATVCalendarCodeSetup.FieldNo("HISSAP Region Code"));
                                    end;
                                18:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Post Code");
                                        FieldRefLoc := RecordRefLoc.Field(PostCode.fieldno(code));
                                    end;
                                21:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Country/Region");
                                        FieldRefLoc := RecordRefLoc.Field(CountryRegion.fieldno(Code));
                                    end;
                                29:
                                    begin
                                        RecordRefLoc.Open(DATABASE::"Dimension Value");
                                        FieldRefLoc := RecordRefLoc.Field(DimensionValue.fieldno("Dimension Code"));
                                        FieldRefLoc.SetRange(GLSetupLoc."Global Dimension 1 Code");
                                        FieldRefLoc := RecordRefLoc.Field(DimensionValue.fieldno(Code));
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
            CreateNewPostCode(IncomingHRDataLineLoc);
        until IncomingHRDataLineLoc.Next = 0;
        exit(ReturnValueLoc);
    end;

    local procedure CheckEmptyFields(IncomingHRDataHeaderEntryNoPar: Integer): Boolean
    var
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
        C_EmptyFieldError: Label 'The Field %1 cannot be empty.';
        RecIDLoc: RecordID;
        ReturnValueLoc: Boolean;
        C_InvalidEmailAddressErr: Label 'The email address "%1" is not valid.';
    begin
        ReturnValueLoc := true;
        IncomingHRDataLineLoc.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        IncomingHRDataLineLoc.FINDSET(FALSE);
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
        until IncomingHRDataLineLoc.Next = 0;
        exit(ReturnValueLoc);
    end;

    local procedure TransferHRDataToDatabase(IncomingHRDataHeaderEntryNoPar: Integer)
    var
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        SAPIncomingHRCockpitDataLin: Record HISSAPIncomingHRCockpitDataLin;
    begin
        SAPIncomingHRCockpitDataLin.SetRange("Inc. G/L Data Header Entry No.", IncomingHRDataHeaderEntryNoPar);
        SAPIncomingHRCockpitDataLin.SetRange("New Employee", false);
        if SAPIncomingHRCockpitDataLin.IsEmpty then begin
            exit;
        end else begin
            SAPIncomingHRCockpitDataLin.FINDSET(FALSE);
            repeat
                KVSPSAHRCockpit.SetInsertFromSAP(true);
                KVSPSAHRCockpit.SetSkipConfirmationOnInsert(true);
                KVSPSAHRCockpit.Get(SAPIncomingHRCockpitDataLin."Employee No.");
                KVSPSAHRCockpit.TransferData;
            until SAPIncomingHRCockpitDataLin.Next = 0;
        end;
    end;

    local procedure SetFieldNotoMapTransactionData()
    var
        SAPIncomingHRCockpitDataLin: Record HISSAPIncomingHRCockpitDataLin;
    begin
        MaxArrayNoMappingFieldNo := 0;
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.fieldno("Employee No.")); // Employee No.
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.fieldno(County)); // County
        // InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.Fieldno("Post Code");
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.fieldno("Country/Region Code")); // Country/Region Code
        InsertFieldNotoMap(SAPIncomingHRCockpitDataLin.fieldno("Cost Center Code")); // Cost Center Code
    end;

    local procedure InsertFieldNotoMap(InsertFiedlNoPar: Integer)
    begin
        MaxArrayNoMappingFieldNo += 1;
        MappingFieldNo[MaxArrayNoMappingFieldNo] := InsertFiedlNoPar;
    end;

    local procedure DeleteErrorMessages(RecordIDPar: RecordID; IncomingHRDataHeaderEntryNoPar: Integer)
    var
        IncomingHRDataErrorLoc: Record "HISIncoming HR Data Error Log";
        IncomingHRDataLineLoc: Record HISSAPIncomingHRCockpitDataLin;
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

    local procedure SetErrorMessages(RecordIDPar: RecordID; IncomingHRDataLinePar: Record HISSAPIncomingHRCockpitDataLin; LineNoPar: Integer; ErrorTextPar: Text)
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

    local procedure CheckAccoutingUnit(AccUnitPar: Code[10]; IncHRDataLinePar: Record HISSAPIncomingHRCockpitDataLin): Boolean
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

    internal procedure IgnoreErrorLog(var HRCockpitDataHdrVar: Record HISSAPIncomingHRCockpitDataHdr)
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

    local procedure ValidateCostCenter(var HRCockpitDataLineVar: Record HISSAPIncomingHRCockpitDataLin; var HRCockpitVar: Record "KVSPSAHR Cockpit")
    var
        KVSPSAHRCockpit: Record "KVSPSAHR Cockpit";
        DefaultDimension: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        GeneralLedgerSetup.Get;
        if DefaultDimension.Get(DATABASE::"KVSPSAHR Cockpit", HRCockpitDataLineVar."Employee No.", GeneralLedgerSetup."Global Dimension 1 Code") then begin
            if DefaultDimension."Dimension Value Code" <> HRCockpitDataLineVar."Cost Center Code" then begin
                DimensionManagement.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
                DimensionManagement.SaveDefaultDim(DATABASE::"KVSPSAHR Cockpit", KVSPSAHRCockpit."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
            end;
        end else begin
            DimensionManagement.ValidateDimValueCode(1, HRCockpitDataLineVar."Cost Center Code");
            DimensionManagement.SaveDefaultDim(DATABASE::"KVSPSAHR Cockpit", KVSPSAHRCockpit."Employee No.", 1, HRCockpitDataLineVar."Cost Center Code");
        end;
    end;

    local procedure CreateNewPostCode(var SAPIncomingHRCockpitDataLine: Record HISSAPIncomingHRCockpitDataLin)
    var
        PostCode: Record "Post Code";
    begin
        if not PostCode.Get(SAPIncomingHRCockpitDataLine."Post Code", SAPIncomingHRCockpitDataLine.City) then begin
            PostCode.Init;
            PostCode.Code := SAPIncomingHRCockpitDataLine."Post Code";
            PostCode.Validate(City, SAPIncomingHRCockpitDataLine.City);
            PostCode."Country/Region Code" := SAPIncomingHRCockpitDataLine."Country/Region Code";
            PostCode.Insert(false);
        end;
    end;
}
