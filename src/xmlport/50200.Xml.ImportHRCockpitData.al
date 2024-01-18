xmlport 50200 "HISImport HR Cockpit Data"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     131          Created
    // 
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS028  2019-11-22  DAKO    948          Write Protocol Record

    Caption = 'Import HR Cockpit Data';
    Format = VariableText;
    FieldDelimiter = '<None>';
    FieldSeparator = ';';
    FormatEvaluate = Xml;
    RecordSeparator = '<CR/LF>';
    //UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(inchrdataline; "Incoming HR Cockpit Data Line")
            {
                RequestFilterFields = "Inc. G/L Data Header Entry No.";
                XmlName = 'IncHrDataLine';
                textelement(accountunitinput)
                {
                    XmlName = 'IncAccUnit';

                    trigger OnAfterAssignVariable()
                    begin
                        if AccountUnitInput <> SAPInterfaceSetup."Accounting Unit" then begin
                            IncHRDataHeader.Status := IncHRDataHeader.Status::Error;
                            IncHrDataLine."Incoming Accounting Unit" := AccountUnitInput;
                        end else begin
                            IncHrDataLine."Incoming Accounting Unit" := AccountUnitInput;
                        end;
                    end;
                }
                textelement(employeenoinput)
                {
                    XmlName = 'EmployeeNo';

                    trigger OnAfterAssignVariable()
                    begin
                        if EmployeeNoInput <> '' then begin
                            IncHrDataLine."Employee No." := DelChr(EmployeeNoInput, '<', '0');
                        end;
                    end;
                }
                fieldelement(Abbrev; IncHrDataLine.Abbreviation)
                {
                    FieldValidate = no;
                }
                textelement(sexinput)
                {
                    XmlName = 'Sex';

                    trigger OnAfterAssignVariable()
                    begin
                        if SexInput <> '' then begin
                            case SexInput of
                                '0':
                                    begin
                                        IncHrDataLine.Sex := IncHrDataLine.Sex::" ";
                                    end;
                                '1':
                                    begin
                                        IncHrDataLine.Sex := IncHrDataLine.Sex::Male;
                                    end;
                                '2':
                                    begin
                                        IncHrDataLine.Sex := IncHrDataLine.Sex::Female;
                                    end;
                            end;
                        end;
                    end;
                }
                fieldelement(FirstName; IncHrDataLine."First Name")
                {
                    FieldValidate = no;
                }
                fieldelement(LastName; IncHrDataLine."Last Name")
                {
                    FieldValidate = no;
                }
                fieldelement(Street; IncHrDataLine.Address)
                {
                    FieldValidate = no;
                }
                fieldelement(Street2; IncHrDataLine."Address 2")
                {
                }
                fieldelement(PostCode; IncHrDataLine."Post Code")
                {
                    FieldValidate = no;
                }
                fieldelement(City; IncHrDataLine.City)
                {
                    FieldValidate = no;
                }
                fieldelement(Country; IncHrDataLine."Country/Region Code")
                {
                    FieldValidate = no;
                }
                fieldelement(County; IncHrDataLine.County)
                {
                    FieldValidate = no;
                }
                textelement(birthdateinput)
                {
                    XmlName = 'BDay';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(BirthDateInput) then begin
                            IncHrDataLine."Birth Date" := ConvertDate(BirthDateInput);
                        end;
                    end;
                }
                textelement(empldateinput)
                {
                    XmlName = 'EmploymentDate';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(EmplDateInput) then begin
                            IncHrDataLine."Employment Date" := ConvertDate(EmplDateInput);
                        end;
                    end;
                }
                textelement(banknameinput)
                {
                    XmlName = 'BankName';

                    trigger OnAfterAssignVariable()
                    begin
                        if BankNameInput <> '' then begin
                            IncHrDataLine."Bank Name" := CopyStr(BankNameInput, 1, 50);
                        end;
                    end;
                }
                fieldelement(IBANCode; IncHrDataLine.IBAN)
                {
                    FieldValidate = no;
                }
                textelement(costcenterinput)
                {
                    XmlName = 'CostCenter';

                    trigger OnAfterAssignVariable()
                    begin
                        if CostCenterInput <> '' then begin
                            IncHrDataLine."Cost Center Code" := DelChr(CostCenterInput, '<', '0');
                        end;
                    end;
                }
                textelement(inactivedateinput)
                {
                    MinOccurs = Zero;
                    XmlName = 'InteractivCode';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(InactiveDateInput) then begin
                            IncHrDataLine."Inactive Date" := ConvertDate(InactiveDateInput);
                        end;
                    end;
                }

                trigger OnAfterInitRecord()
                begin
                    if IncHRHeaderNo = 0 then begin
                        IncHRDataHeader.Init;
                        IncHRDataHeader.Insert(true);
                        IncHRHeaderNo := IncHRDataHeader."Entry No.";
                    end;

                    IncHrDataLine."Inc. G/L Data Header Entry No." := IncHRDataHeader."Entry No.";
                    if LastLineNo = 0 then begin
                        IncHrDataLine."Line No." := 10000;
                    end else begin
                        IncHrDataLine."Line No." := LastLineNo + 10000;
                    end;
                    LastLineNo := IncHrDataLine."Line No.";
                    BirthDateInput := '';
                    EmplDateInput := '';
                    BankNameInput := '';
                    InactiveDateInput := '';
                    SexInput := '';
                    CostCenterInput := '';
                    EmployeeNoInput := '';
                end;

                trigger OnBeforeInsertRecord()
                begin
                    //HIS028.dako++
                    iCounter += 1;
                    //HIS028.dako--
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnInitXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('HRDATA', 0, 0, 'Incoming Request', 0);
        Commit;
        iCounter := 0;
        //HIS028.dako--
    end;

    trigger OnPostXmlPort()
    begin
        //HIS028.dako++
        HISMgt.InsertSAPProtocol('HRDATA', 0, 0, StrSubstNo('%1 Records received', iCounter), IncHRHeaderNo);
        //HIS028.dako--
    end;

    trigger OnPreXmlPort()
    var
        UserSetupLoc: Record "User Setup";
    begin
    end;

    var
        SAPInterfaceSetup: Record "SAP Interface Setup";
        IncHRDataHeader: Record "Incoming HR Cockpit Data Hdr.";
        LastLineNo: Integer;
        IncHRHeaderNo: Integer;
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;

    local procedure ConvertDate(InputDatePar: Text): Date
    var
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        DayLoc := 0;
        MonthLoc := 0;
        YearLoc := 0;
        Evaluate(DayLoc, CopyStr(InputDatePar, 7, 2));
        Evaluate(MonthLoc, CopyStr(InputDatePar, 5, 2));
        Evaluate(YearLoc, CopyStr(InputDatePar, 1, 4));
        exit(DMY2Date(DayLoc, MonthLoc, YearLoc));
    end;

    [Scope('Internal')]
    procedure ReturnNewEntryNo(): Integer
    begin
        exit(IncHRDataHeader."Entry No.");
    end;

    local procedure IsEmptyDate(DateInput: Text): Boolean
    begin
        exit(DateInput in ['', '0', '00000000']);
    end;
}

