xmlport 50200 "HISImport HR Cockpit Data"
{
    Caption = 'Import HR Cockpit Data';
    //FieldDelimiter = '<None>';
    //FieldSeparator = ';';
    //RecordSeparator = '<CR/LF>';
    Format = Xml;
    FormatEvaluate = Xml;
    Encoding = UTF8;
    XmlVersionNo = V10;
    Direction = Import;

    UseDefaultNamespace = true;

    schema
    {
        textelement(Root)
        {
            tableelement(inchrdataline; HISSAPIncomingHRCockpitDataLin)
            {
                RequestFilterFields = "Inc. G/L Data Header Entry No.";
                XmlName = 'IncHrDataLine';
                textelement(accountunitinput)
                {
                    XmlName = 'IncAccUnit';

                    trigger OnAfterAssignVariable()
                    begin
                        if accountunitinput <> SAPInterfaceSetup."Accounting Unit" then begin
                            IncHRDataHeader.Status := IncHRDataHeader.Status::Error;
                            inchrdataline."Incoming Accounting Unit" := accountunitinput;
                        end else
                            inchrdataline."Incoming Accounting Unit" := accountunitinput;
                    end;
                }
                textelement(employeenoinput)
                {
                    XmlName = 'EmployeeNo';

                    trigger OnAfterAssignVariable()
                    begin
                        if employeenoinput <> '' then
                            inchrdataline."Employee No." := CopyStr(DelChr(employeenoinput, '<', '0'), 1, MaxStrLen(inchrdataline."Employee No."));
                    end;
                }
                fieldelement(Abbrev; inchrdataline.Abbreviation)
                {
                    FieldValidate = No;
                }
                textelement(sexinput)
                {
                    XmlName = 'Sex';

                    trigger OnAfterAssignVariable()
                    begin
                        if sexinput <> '' then
                            case sexinput of
                                '0':

                                    inchrdataline.Sex := inchrdataline.Sex::" ";
                                '1':

                                    inchrdataline.Sex := inchrdataline.Sex::Male;
                                '2':

                                    inchrdataline.Sex := inchrdataline.Sex::Female;
                            end;
                    end;
                }
                fieldelement(FirstName; inchrdataline."First Name")
                {
                    FieldValidate = No;
                }
                fieldelement(LastName; inchrdataline."Last Name")
                {
                    FieldValidate = No;
                }
                fieldelement(Street; inchrdataline.Address)
                {
                    FieldValidate = No;
                }
                fieldelement(Street2; inchrdataline."Address 2") { }
                fieldelement(PostCode; inchrdataline."Post Code")
                {
                    FieldValidate = No;
                }
                fieldelement(City; inchrdataline.City)
                {
                    FieldValidate = No;
                }
                fieldelement(Country; inchrdataline."Country/Region Code")
                {
                    FieldValidate = No;
                }
                fieldelement(County; inchrdataline.County)
                {
                    FieldValidate = No;
                }
                textelement(birthdateinput)
                {
                    XmlName = 'BDay';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(birthdateinput) then
                            inchrdataline."Birth Date" := ConvertDate(birthdateinput);
                    end;
                }
                textelement(empldateinput)
                {
                    XmlName = 'EmploymentDate';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(empldateinput) then
                            inchrdataline."Employment Date" := ConvertDate(empldateinput);
                    end;
                }
                textelement(banknameinput)
                {
                    XmlName = 'BankName';

                    trigger OnAfterAssignVariable()
                    begin
                        if banknameinput <> '' then
                            inchrdataline."Bank Name" := CopyStr(banknameinput, 1, 50);
                    end;
                }
                fieldelement(IBANCode; inchrdataline.IBAN)
                {
                    FieldValidate = No;
                }
                textelement(costcenterinput)
                {
                    XmlName = 'CostCenter';

                    trigger OnAfterAssignVariable()
                    begin
                        if costcenterinput <> '' then
                            inchrdataline."Cost Center Code" := CopyStr(DelChr(costcenterinput, '<', '0'), 1, maxstrlen(inchrdataline."Cost Center Code"));
                    end;
                }
                textelement(inactivedateinput)
                {
                    MinOccurs = Zero;
                    XmlName = 'InteractivCode';

                    trigger OnAfterAssignVariable()
                    begin
                        if not IsEmptyDate(inactivedateinput) then
                            inchrdataline."Inactive Date" := ConvertDate(inactivedateinput);
                    end;
                }

                trigger OnAfterInitRecord()
                begin
                    if IncHRHeaderNo = 0 then begin
                        IncHRDataHeader.Init();
                        IncHRDataHeader.Insert(true);
                        IncHRHeaderNo := IncHRDataHeader."Entry No.";
                    end;

                    inchrdataline."Inc. G/L Data Header Entry No." := IncHRDataHeader."Entry No.";
                    if LastLineNo = 0 then
                        inchrdataline."Line No." := 10000
                    else
                        inchrdataline."Line No." := LastLineNo + 10000;
                    LastLineNo := inchrdataline."Line No.";
                    birthdateinput := '';
                    empldateinput := '';
                    banknameinput := '';
                    inactivedateinput := '';
                    sexinput := '';
                    costcenterinput := '';
                    employeenoinput := '';
                end;

                trigger OnBeforeInsertRecord()
                begin
                    iCounter += 1;
                end;
            }
        }
    }

    requestpage
    {
    }

    trigger OnInitXmlPort()
    var
        IncomingRequestLabel: Label 'Incoming Request';
    begin
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, IncomingRequestLabel, 0);
        Commit();
        iCounter := 0;
    end;

    trigger OnPostXmlPort()
    var
        RecordsReceivedLabel: Label '%1 Records Received';
    begin
        HISMgt.InsertSAPProtocol('HRDATA', Enum::HISSAPDirection::Incoming, Enum::HISSAPActionType::Transfer, StrSubstNo(RecordsReceivedLabel, iCounter), IncHRHeaderNo);
    end;

    var
        IncHRDataHeader: Record HISSAPIncomingHRCockpitDataHdr;
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        HISMgt: Codeunit "HIS Management";
        iCounter: Integer;
        IncHRHeaderNo: Integer;
        LastLineNo: Integer;

    internal procedure ReturnNewEntryNo(): Integer
    begin
        exit(IncHRDataHeader."Entry No.");
    end;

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

    local procedure IsEmptyDate(DateInput: Text): Boolean
    begin
        exit(DateInput in ['', '0', '00000000']);
    end;
}
