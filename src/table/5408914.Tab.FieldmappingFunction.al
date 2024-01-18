table 5408914 "HISFieldmapping Function"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // KVS/tme   Thomas Meyer
    // KVS/mfe   Michael Feise
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2015-09-21  HAG/kh              [TODAY] use current locale settings
    // 002       2015-11-17  HAG/kh              [TODAY] corrections
    // 003       2016-04-18  HAG/rb              Vorgangsnummer mit Mehrfachwerten versorgen in Tabellen 38, 120 und 122
    // 004       2017-07-24  KVS/tme             Redesign
    // 005       2017-07-31  KVS/mfe             Additional transaction numbers determined
    // 
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2014-08-18  mr   539          SalesHeader + PurchaseHeader - ContactNo of company
    // 002 2016-09-29  mr                EXTPurchDocNo
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2015-10-22  mr                Travel Documents
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION Projekt HIS
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-06-02  mfe  1509         Add funktion [ADVPLANNO]
    // 002 2022-02-09  mfe  1596         Add functions [GETGDEBNO], [GETGDEBNAME], [GETGKREDNO], [GETGKREDNAME]
    // 003 2022-02-11  mfe  1587         Add functions [TIMESHEETWEEK], [TIMESHEETYEAR], [YEAR], [WEEK], [GETRESOURCENAME]
    // 004 2022-02-14  mfe  1596_01      add Table "GuaranteeStatementLoc" to function [GETVORGANG] for table 38.
    // 005 2022-02-18  mfe  1596_02      add table 50034 to function [ADVPLANNO]
    // 006 2022-02-25  mfe  1587_01      add function [GETJOBSTIMESHEET]
    // 007 2022-04-08  mfe  1695         add function [GETPERIODOFNOT]
    // 008 2022-11-03  mfe  P0034        extend function [ADVPLANNO] for table 67420
    // 009 2022-11-09  mfe  HOER46-26    function [GETVORGANG]: table 38, 122, 124: use "Order No." instead of "Order No. (OLD)"
    // 010 2023-02-13  kha  HOER46-61    add function [GETWORKPACKAGECODES]
    // 011 2023-02-16  mfe  HOER46-70    exted funktion [GETVORGANG], searching posted invoice from order too
    //                                   and search from 5109
    // 012 2023-05-10  mfe  HOER45-61_03 Add "Job No." to function [GETVORGANG] in Table 38, 122

    Caption = 'Fieldmapping Function';

    fields
    {
        field(10; "Code"; Code[50])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(15; "Schema Type"; Option)
        {
            Caption = 'Schema Type';
            OptionCaption = 'ECMBridge Schema,SAPERION DDC';
            OptionMembers = ECMBridge,SAPERION;
        }
        field(20; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(30; "System"; Boolean)
        {
            Caption = 'System';
        }
    }

    keys
    {
        key(Key1; "Code", "Schema Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField(System, false);
    end;

    trigger OnInsert()
    begin
        if System and ((StrPos(Code, '[') = 0) or (StrPos(Code, ']') = 0)) then
            Error(Text0001);
    end;

    trigger OnRename()
    begin
        TestField(System, false);
    end;

    var
        Text0001: Label 'Wrong syntax. Use [ and ].';

    [Scope('Internal')]
    procedure GetAlternativeValue(EntryNo: Integer; TableID: Integer; RecPosition: Text[1024]; "Object": Option Index,"Report",Scan,File,Image,Tray,"Print Document"; "Archive/Query": Option Archive,"Query"; FileName: Text[1024]; BatchCode: Code[10]; var ReturnValue: array[1000] of Text)
    var
        ArchiveSetup: Record "ECMBridge Setup";
        Project: Record Job;
        Kreditor: Record Vendor;
        Debitor: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesShipmHdr: Record "Sales Shipment Header";
        SalesShipmLineLoc: Record "Sales Shipment Line";
        SalesInvHdr: Record "Sales Invoice Header";
        SalesInvLineLoc: Record "Sales Invoice Line";
        SalesCrMemoHdr: Record "Sales Cr.Memo Header";
        SalesCrMemoLineLoc: Record "Sales Cr.Memo Line";
        RetRcptHdr: Record "Return Receipt Header";
        ReturnReceiptLineLoc: Record "Return Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLineLoc: Record "Purchase Line";
        PurchRcptHdr: Record "Purch. Rcpt. Header";
        PurchInvHdr: Record "Purch. Inv. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchInvLine: Record "Purch. Inv. Line";
        PurchCrMemoHdrLoc: Record "Purch. Cr. Memo Hdr.";
        PurchCrMemoLineLoc: Record "Purch. Cr. Memo Line";
        RetShipmHdrLoc: Record "Return Shipment Header";
        ReturnShipmentLineLoc: Record "Return Shipment Line";
        ContBusRel: Record "Contact Business Relation";
        Cust: Record Customer;
        Vend: Record Vendor;
        WinLan: Record "Windows Language";
        SaperionBridge: Codeunit ECMBridge;
        RecRef: RecordRef;
        FldRef: FieldRef;
        CR: Char;
        LF: Char;
        Bridge2: Integer;
        i: Integer;
        iLoc: Integer;
        jLoc: Integer;
        retval: Integer;
        retvalx: Text;
        txvalue1: Text[255];
        txvalue2: Text[255];
        day: Text[30];
        month: Text[30];
        year: Text[30];
        dtvalue: DateTime;
        ok: Boolean;
        ValueExistsLoc: Boolean;
        d: Dialog;
        _kfw_: Boolean;
        contactLoc: Record Contact;
        jobLoc: Record Job;
        ServHeaderLoc: Record "Service Header";
        purchaseHeaderLoc: Record "Purchase Header";
        PurchLineLoc: Record "Purchase Line";
        ReturnShipHeaderLoc: Record "Return Shipment Header";
        salesShipmentHeaderLoc: Record "Sales Shipment Header";
        salesShipmentLineLoc: Record "Sales Shipment Line";
        salesInvoiceHeaderLoc: Record "Sales Invoice Header";
        salesInvoiceLineLoc: Record "Sales Invoice Line";
        salesCrMemoHeaderLoc: Record "Sales Cr.Memo Header";
        PurchRcptHeaderLoc: Record "Purch. Rcpt. Header";
        PurchRcptLineLoc: Record "Purch. Rcpt. Line";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        purchInvLineLoc: Record "Purch. Inv. Line";
        PurchCrMemoHeaderLoc: Record "Purch. Cr. Memo Hdr.";
        purchaseHeaderArchiveLoc: Record "Purchase Header Archive";
        purchaseLineArchiveLoc: Record "Purchase Line Archive";
        salesHeaderArchiveLoc: Record "Sales Header Archive";
        salesLineArchiveLoc: Record "Sales Line Archive";
        jobNoTestLoc: Code[400];
        _PSA_: Integer;
        TEAccountLoc: Record "CRK Account";
        TEPartAccountLoc: Record "CRK Part Account";
        TEPartAccountLineLoc: Record "CRK Part Account Line";
        TEPostedAccountLoc: Record "CRK Posted Account";
        TEPostedPartAccountLoc: Record "CRK Posted Part Account";
        TEPostedPartAccountLineLoc: Record "CRK Posted Part Account Line";
        TEEmployeeLoc: Record "CRK Employee";
        barcodeFlagLoc: Record "Barcode flag";
        _HIS_: Integer;
        GuaranteeStatementLoc: Record "Guarantee Statement";
        TimeSheetLineLoc: Record "Time Sheet Line";
        TimeSheetStartDateLoc: Date;
        ResourceLoc: Record Resource;
        ResourceNoLoc: Code[20];
        TimeSheetHeaderLoc: Record "Time Sheet Header";
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        TimeSheetLine2Loc: Record "Time Sheet Line";
        TimeSheetHeaderNoLoc: Code[20];
        InsuranceLoc: Record Insurance;
        AdvancePlanningEntry2Loc: Record "Advance Planning Entry";
        SessionManagementLoc: Codeunit "ECMBridge Session Management";
        [RunOnClient]
        WorkNoStringLoc: DotNet String;
        [RunOnClient]
        SeparatorLoc: DotNet String;
        [RunOnClient]
        WorkNoLoc: DotNet String;
    begin
        case Code of
            '[KEEPEMPTY]':
                ReturnValue[1] := '';
            '[DATETIME]':
                ReturnValue[1] := Format(CurrentDateTime);
            '[TIME]':
                ReturnValue[1] := Format(Time);
                // Start KVS003
            '[YEAR]':
                ReturnValue[1] := Format(CurrentDateTime, 0, '<Week Year4>');
            '[WEEK]':
                ReturnValue[1] := Format(CurrentDateTime, 0, '<Week>');
                // Stop KVS003
            '[TABLENAME]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Find('=');
                    ReturnValue[1] := RecRef.Name;
                    RecRef.Close;
                end;
            '[TABLECAPTION]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Find('=');
                    ReturnValue[1] := RecRef.Caption;
                    RecRef.Close;
                end;

            '[TODAY]':
                begin
                    dtvalue := CurrentDateTime;
                    day := Format(Date2DMY(DT2Date(dtvalue), 1));
                    if StrLen(day) < 2 then
                        day := '0' + day;
                    month := Format(Date2DMY(DT2Date(dtvalue), 2));
                    if StrLen(month) < 2 then
                        month := '0' + month;
                    year := Format(Date2DMY(DT2Date(dtvalue), 3));
                    //002.HAG/kh, start
                    case WindowsLanguage of
                        //1043: Holland - TT-MM-JJJJ   (nl-NL)
                        //2067: Belgien - TT/MM/JJJJ   (nl-BE)
                        //1038: Ungarn - JJJJ.MM.TT.   (hu-HU)
                        //1051: Slowakei - TT.MM.JJJJ  (sk-SK)

                        1031, 3079, 2055, 1051: //Deutschland, Österreich, Schweiz, Slowakei
                            begin
                                txvalue1 := day + '.' + month + '.' + year;
                            end;
                        1036, 1040, 2067:  //Frankreich, Italien, Belgien
                            begin
                                txvalue1 := day + '/' + month + '/' + year;
                            end;
                        1043:  //Holland
                            begin
                                txvalue1 := day + '-' + month + '-' + year;
                            end;
                        1038: //Ungarn
                            begin
                                txvalue1 := year + '.' + month + '.' + day;
                            end;
                        else begin
                                txvalue1 := month + '/' + day + '/' + year;
                            end;
                    end;
                    //002.HAG/kh, end
                    ReturnValue[1] := txvalue1;
                end;
            '[TODAYNORMALIZED]':
                begin
                    dtvalue := CurrentDateTime;
                    day := Format(Date2DMY(DT2Date(dtvalue), 1));
                    if StrLen(day) < 2 then
                        day := '0' + day;
                    month := Format(Date2DMY(DT2Date(dtvalue), 2));
                    if StrLen(month) < 2 then
                        month := '0' + month;
                    year := Format(Date2DMY(DT2Date(dtvalue), 3));
                    txvalue1 := day + '.' + month + '.' + year;
                    ReturnValue[1] := txvalue1;
                end;
            '[WORKDATE]':
                ReturnValue[1] := Format(WorkDate);
            '[USERID]':
                ReturnValue[1] := Format(UserId);
            '[COMPANYNAME]':
                begin
                    ArchiveSetup.Get;
                    if ArchiveSetup."Company Name" <> '' then
                        ReturnValue[1] := ArchiveSetup."Company Name"
                    else
                        ReturnValue[1] := CompanyName;
                end;

            //Mehrfachfeld Artikelnr!
            '[ARTIKELNR]':
                begin
                    SalesHeader.SetPosition(RecPosition);
                    SalesHeader.Find('=');
                    SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                    SalesLine.SetRange("Document No.", SalesHeader."No.");
                    SalesLine.SetRange(Type, SalesLine.Type::Item);
                    SalesLine.SetFilter("No.", '<>%1', '');
                    iLoc := 0;
                    if SalesLine.FindSet then
                        repeat
                            iLoc += 1;
                            if iLoc <= 1000 then
                                ReturnValue[iLoc] := SalesLine."No.";
                        until SalesLine.Next = 0;
                end;
            '[VORGANGSNR]':
                case TableID of
                    36:
                        begin
                            SalesHeader.SetPosition(RecPosition);
                            SalesHeader.Find('=');
                            if SalesHeader."Quote No." <> '' then
                                ReturnValue[1] := SalesHeader."Quote No."
                            else
                                ReturnValue[1] := SalesHeader."No.";
                        end;
                    110:
                        begin
                            SalesShipmHdr.SetPosition(RecPosition);
                            SalesShipmHdr.Find('=');
                            if SalesShipmHdr."Quote No." <> '' then
                                ReturnValue[1] := SalesShipmHdr."Quote No."
                            else
                                ReturnValue[1] := SalesShipmHdr."Order No.";
                        end;
                    112:
                        begin
                            SalesInvHdr.SetPosition(RecPosition);
                            SalesInvHdr.Find('=');
                            if SalesInvHdr."Quote No." <> '' then
                                ReturnValue[1] := SalesInvHdr."Quote No."
                            else
                                if SalesInvHdr."Order No." <> '' then
                                    ReturnValue[1] := SalesInvHdr."Order No."
                                else
                                    ReturnValue[1] := SalesInvHdr."No.";
                        end;

                    //Achtung GS und Rcksendung noch definieren
                    /*
                    114:
                      BEGIN
                        SalesCrMemoHdr.SETPOSITION(RecPosition);
                        SalesCrMemoHdr.FIND('=');
                        ReturnValue[1] := SalesCrMemoHdr."No.";
                      END;

                    6660:
                      BEGIN
                        RetRcptHdr.SETPOSITION(RecPosition);
                        RetRcptHdr.FIND('=');
                        ReturnValue[1] := RetRcptHdr."No.";
                      END;
                    */
                    //ab hier Einkauf
                    38:
                        begin
                            PurchaseHeader.SetPosition(RecPosition);
                            PurchaseHeader.Find('=');
                            if PurchaseHeader."Quote No." <> '' then
                                ReturnValue[1] := PurchaseHeader."Quote No."
                            else
                                ReturnValue[1] := PurchaseHeader."No.";
                        end;
                    120:
                        begin
                            PurchRcptHdr.SetPosition(RecPosition);
                            PurchRcptHdr.Find('=');
                            if PurchRcptHdr."Quote No." <> '' then
                                ReturnValue[1] := PurchRcptHdr."Quote No."
                            else
                                if PurchRcptHdr."Order No." <> '' then
                                    ReturnValue[1] := PurchRcptHdr."Order No."
                                else
                                    ReturnValue[1] := PurchRcptHdr."No.";
                        end;
                    122:
                        begin
                            PurchInvHdr.SetPosition(RecPosition);
                            PurchInvHdr.Find('=');
                            if PurchInvHdr."Quote No." <> '' then
                                ReturnValue[1] := PurchInvHdr."Quote No."
                            else
                                if PurchInvHdr."Order No." <> '' then
                                    ReturnValue[1] := PurchInvHdr."Order No."
                                else
                                    ReturnValue[1] := PurchInvHdr."No.";
                        end;

                        //Achtung GS und Rcksendung noch definieren
                        /*
                        124:
                          BEGIN
                            PurchCrMemoHdr.SETPOSITION(RecPosition);
                            PurchCrMemoHdr.FIND('=');
                            ReturnValue[1] := PurchCrMemoHdr."No.";
                          END;
                        6650:
                          BEGIN
                            RetShipmHdr.SETPOSITION(RecPosition);
                            RetShipmHdr.FIND('=');
                            ReturnValue[1] := RetShipmHdr."No.";
                          END;
                        */
                end;
            '[CONTACTSEARCH]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Get(RecRef.RecordId);
                    FldRef := RecRef.Field(1);
                    ContBusRel.SetRange("Contact No.", Format(FldRef));
                    if ContBusRel.FindFirst then
                        if ContBusRel."Business Relation Code" = 'DEB' then begin
                            if Cust.Get(ContBusRel."No.") then
                                ReturnValue[1] := Cust."No."
                            else begin
                                if Vend.Get(ContBusRel."No.") then
                                    ReturnValue[1] := Vend."No.";
                            end;
                        end
                        else
                            ReturnValue[1] := '';
                end;
            '[CONTACTSEARCHCUST]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Get(RecRef.RecordId);
                    FldRef := RecRef.Field(1);
                    ContBusRel.SetRange("No.", Format(FldRef));
                    ContBusRel.SetRange("Business Relation Code", 'DEB');
                    if ContBusRel.FindFirst then
                        ReturnValue[1] := ContBusRel."Contact No."
                    else
                        ReturnValue[1] := '';
                end;
            '[CONTACTSEARCHVEND]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Get(RecRef.RecordId);
                    FldRef := RecRef.Field(1);
                    ContBusRel.SetRange("No.", Format(FldRef));
                    ContBusRel.SetRange("Business Relation Code", 'KRED');
                    if ContBusRel.FindFirst then
                        ReturnValue[1] := ContBusRel."Contact No."
                    else
                        ReturnValue[1] := '';
                end;
            '[CONTACTSEARCHBOTH]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Get(RecRef.RecordId);
                    FldRef := RecRef.Field(1);
                    ContBusRel.SetRange("No.", Format(FldRef));
                    if ContBusRel.FindSet then
                        if ContBusRel.Count > 1 then begin
                            iLoc := 0;
                            repeat
                                iLoc += 1;
                                if iLoc <= 1000 then
                                    ReturnValue[iLoc] := ContBusRel."Contact No.";
                            until SalesLine.Next = 0;
                        end else
                            ReturnValue[1] := ContBusRel."Contact No."
                    else
                        ReturnValue[1] := '';
                end;

            // start 003       2016-04-18  HAG/rb   Vorgangsnummer mit Mehrfachwerten versorgen
            // Start KVS004.tme
            '[GETVORGANG]':
                begin
                    case TableID of
                        // Sales Header
                        36:
                            begin
                                SalesHeader.SetPosition(RecPosition);
                                SalesHeader.Find('=');
                                iLoc := 0;
                                if SalesHeader."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesHeader."No.");
                                end;
                                if SalesHeader."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesHeader."Quote No.");
                                end;
                                if SalesHeader."Return Receipt No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesHeader."Return Receipt No.");
                                end;
                                SalesLine.Reset;
                                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                                SalesLine.SetRange("Document No.", SalesHeader."No.");
                                if SalesLine.FindSet(false, false) then begin
                                    repeat
                                        if SalesLine."Shipment No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesLine."Shipment No.");
                                        end;
                                        if SalesLine."Purchase Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesLine."Purchase Order No.");
                                        end;
                                        if SalesLine."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesLine."Blanket Order No.");
                                        end;
                                        if SalesLine."Return Receipt No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesLine."Return Receipt No.");
                                        end;
                                    until (SalesLine.Next = 0) or (iLoc >= 1000)
                                end;

                            end;

                        // Purchase Header
                        38:
                            begin
                                PurchaseHeader.SetPosition(RecPosition);
                                PurchaseHeader.Find('=');
                                iLoc := 0;
                                if PurchaseHeader."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeader."No.");
                                end;
                                if PurchaseHeader."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeader."Quote No.");
                                end;
                                if PurchaseHeader."Return Shipment No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeader."Return Shipment No.");
                                end;
                                // Start KVS004
                                if PurchaseHeader."No." <> '' then begin
                                    GuaranteeStatementLoc.Reset;
                                    GuaranteeStatementLoc.SetRange("Order No.", PurchaseHeader."No.");
                                    if GuaranteeStatementLoc.FindSet(false, false) then begin
                                        repeat
                                            SetValuetoArray(ReturnValue, iLoc, GuaranteeStatementLoc."No.");
                                        until (GuaranteeStatementLoc.Next = 0) or (iLoc >= 1000)
                                    end;
                                end;
                                // Stop KVS004
                                // Start KVS011.mfe
                                if PurchaseHeader."Last Posting No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeader."Last Posting No.");
                                end;
                                purchInvLineLoc.Reset;
                                purchInvLineLoc.SetRange("Order No.", PurchaseHeader."No.");
                                purchInvLineLoc.SetRange("Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor No.");
                                if purchInvLineLoc.FindFirst then begin
                                    repeat
                                        SetValuetoArray(ReturnValue, iLoc, purchInvLineLoc."Document No.");
                                    until (purchInvLineLoc.Next = 0) or (iLoc >= 1000)
                                end;
                                // Stop KVS001.mfe
                                PurchaseLineLoc.Reset;
                                PurchaseLineLoc.SetRange("Document Type", PurchaseHeader."Document Type");
                                PurchaseLineLoc.SetRange("Document No.", PurchaseHeader."No.");
                                if PurchaseLineLoc.FindSet(false, false) then begin
                                    repeat
                                        if PurchaseLineLoc."Receipt No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Receipt No.");
                                        end;
                                        if PurchaseLineLoc."Return Shipment No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Return Shipment No.");
                                        end;
                                        if PurchaseLineLoc."Sales Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Sales Order No.");
                                        end;
                                        if PurchaseLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Blanket Order No.");
                                        end;
                                        // Start KVS009.mfe
                                        //                IF PurchaseLineLoc."Order No. (Old)" <> '' THEN BEGIN
                                        //                  SetValuetoArray(ReturnValue,iLoc,PurchaseLineLoc."Order No. (Old)");
                                        if PurchaseLineLoc."Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Order No.");
                                        end;
                                        // Stop KVS009.mfe
                                        // Start KVS012.mfe
                                        if PurchaseLineLoc."Job No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchaseLineLoc."Job No.");
                                        end;
                                        // Stop KVS012.mfe
                                    until (PurchaseLineLoc.Next = 0) or (iLoc >= 1000)
                                end;
                            end;

                        // Purchase Header Archive
                        5109:
                            begin
                                PurchaseHeaderArchive.SetPosition(RecPosition);
                                PurchaseHeaderArchive.Find('=');
                                iLoc := 0;
                                if PurchaseHeaderArchive."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeaderArchive."No.");
                                end;
                                if PurchaseHeaderArchive."Purchase Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeaderArchive."Purchase Quote No.");
                                end;
                                if PurchaseHeaderArchive."Return Shipment No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeaderArchive."Return Shipment No.");
                                end;
                                // Start KVS004
                                if PurchaseHeaderArchive."No." <> '' then begin
                                    GuaranteeStatementLoc.Reset;
                                    GuaranteeStatementLoc.SetRange("Order No.", PurchaseHeaderArchive."No.");
                                    if GuaranteeStatementLoc.FindSet(false, false) then begin
                                        repeat
                                            SetValuetoArray(ReturnValue, iLoc, GuaranteeStatementLoc."No.");
                                        until (GuaranteeStatementLoc.Next = 0) or (iLoc >= 1000)
                                    end;
                                end;
                                // Stop KVS004
                                // Start KVS011.mfe
                                if PurchaseHeaderArchive."Last Posting No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchaseHeaderArchive."Last Posting No.");
                                end;
                                purchInvLineLoc.Reset;
                                purchInvLineLoc.SetRange("Order No.", PurchaseHeaderArchive."No.");
                                purchInvLineLoc.SetRange("Buy-from Vendor No.", PurchaseHeaderArchive."Buy-from Vendor No.");
                                if purchInvLineLoc.FindFirst then begin
                                    repeat
                                        SetValuetoArray(ReturnValue, iLoc, purchInvLineLoc."Document No.");
                                    until (purchInvLineLoc.Next = 0) or (iLoc >= 1000)
                                end;
                                // Stop KVS001.mfe
                                purchaseLineArchiveLoc.Reset;
                                purchaseLineArchiveLoc.SetRange("Document Type", PurchaseHeaderArchive."Document Type");
                                purchaseLineArchiveLoc.SetRange("Document No.", PurchaseHeaderArchive."No.");
                                if purchaseLineArchiveLoc.FindSet(false, false) then begin
                                    repeat
                                        if purchaseLineArchiveLoc."Receipt No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, purchaseLineArchiveLoc."Receipt No.");
                                        end;
                                        if purchaseLineArchiveLoc."Return Shipment No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, purchaseLineArchiveLoc."Return Shipment No.");
                                        end;
                                        if purchaseLineArchiveLoc."Sales Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, purchaseLineArchiveLoc."Sales Order No.");
                                        end;
                                        if purchaseLineArchiveLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, purchaseLineArchiveLoc."Blanket Order No.");
                                        end;
                                    until (purchaseLineArchiveLoc.Next = 0) or (iLoc >= 1000)
                                end;
                            end;
                        // Sales Shipment

                        110:
                            begin
                                SalesShipmHdr.SetPosition(RecPosition);
                                SalesShipmHdr.Find('=');
                                iLoc := 0;
                                if SalesShipmHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesShipmHdr."No.");
                                end;
                                if SalesShipmHdr."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesShipmHdr."Quote No.");
                                end;
                                if SalesShipmHdr."Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesShipmHdr."Order No.");
                                end;
                                SalesShipmLineLoc.Reset;
                                SalesShipmLineLoc.SetRange("Document No.", SalesShipmHdr."No.");
                                if SalesShipmLineLoc.FindSet(false, false) then
                                    repeat
                                        if SalesShipmLineLoc."Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesShipmLineLoc."Order No.");
                                        end;
                                        if SalesShipmLineLoc."Purchase Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesShipmLineLoc."Purchase Order No.");
                                        end;
                                        if SalesShipmLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesShipmLineLoc."Blanket Order No.");
                                        end;
                                    until (SalesShipmLineLoc.Next = 0) or (iLoc >= 1000);
                            end;

                        // Sales Invoice
                        112:
                            begin
                                SalesInvHdr.SetPosition(RecPosition);
                                SalesInvHdr.Find('=');
                                iLoc := 0;
                                if SalesInvHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesInvHdr."No.");
                                end;
                                if SalesInvHdr."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesInvHdr."Quote No.");
                                end;
                                if SalesInvHdr."Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesInvHdr."Order No.");
                                end;
                                if SalesInvHdr."Pre-Assigned No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesInvHdr."Pre-Assigned No.");
                                end;
                                SalesInvLineLoc.Reset;
                                SalesInvLineLoc.SetRange("Document No.", SalesInvHdr."No.");
                                if SalesInvLineLoc.FindSet(false, false) then
                                    repeat
                                        if SalesInvLineLoc."Order No. (Old)" <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesInvLineLoc."Order No. (Old)");
                                        end;
                                        if SalesInvLineLoc."Shipment No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesInvLineLoc."Shipment No.");
                                        end;
                                        if SalesInvLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesInvLineLoc."Blanket Order No.");
                                        end;
                                        // Start KVS005/mfe
                                        // get project no.
                                        if SalesInvLineLoc."Job No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesInvLineLoc."Job No.");
                                        end;
                                        // get booked sales delivery

                                        //                IF SalesInvLineLoc."Order No." <> '' THEN BEGIN
                                        //                  SalesShipmHdr.RESET;
                                        //                  SalesShipmHdr.SETFILTER("Order No.", SalesInvLineLoc."Order No.");
                                        //                  IF SalesShipmHdr.FINDSET(FALSE, FALSE) THEN BEGIN
                                        //                    REPEAT
                                        //                      SetValuetoArray(ReturnValue,iLoc,SalesShipmHdr."No.");
                                        //                    UNTIL (SalesShipmHdr.NEXT = 0) OR (iLoc >= 1000);
                                        //                  END;
                                        //                END;
                                        // Stop KVS005/mfe
                                    until (SalesInvLineLoc.Next = 0) or (iLoc >= 1000);
                            end;

                        // Sales Credit Memo
                        114:
                            begin
                                SalesCrMemoHdr.SetPosition(RecPosition);
                                SalesCrMemoHdr.Find('=');
                                iLoc := 0;
                                if SalesCrMemoHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesCrMemoHdr."No.");
                                end;
                                if SalesCrMemoHdr."Pre-Assigned No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesCrMemoHdr."Pre-Assigned No.");
                                end;
                                if SalesCrMemoHdr."Return Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, SalesCrMemoHdr."Return Order No.");
                                end;
                                SalesCrMemoLineLoc.Reset;
                                SalesCrMemoLineLoc.SetRange("Document No.", SalesCrMemoHdr."No.");
                                if SalesCrMemoLineLoc.FindSet(false, false) then
                                    repeat
                                        if SalesCrMemoLineLoc."Order No. (Old)" <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesCrMemoLineLoc."Order No. (Old)");
                                        end;
                                        if SalesCrMemoLineLoc."Return Receipt No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesCrMemoLineLoc."Return Receipt No.");
                                        end;
                                        if SalesCrMemoLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, SalesCrMemoLineLoc."Blanket Order No.");
                                        end;
                                    until (SalesCrMemoLineLoc.Next = 0) or (iLoc >= 1000);
                            end;

                        // Purchase Receipt
                        120:
                            begin
                                PurchRcptHdr.SetPosition(RecPosition);
                                PurchRcptHdr.Find('=');
                                iLoc := 0;
                                if PurchRcptHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchRcptHdr."No.");
                                end;
                                if PurchRcptHdr."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchRcptHdr."Quote No.");
                                end;
                                if PurchRcptHdr."Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchRcptHdr."Order No.");
                                end;
                                PurchRcptLine.Reset;
                                PurchRcptLine.SetRange("Document No.", PurchRcptHdr."No.");
                                if PurchRcptLine.FindSet(false, false) then begin
                                    repeat
                                        if PurchRcptLine."Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchRcptLine."Order No.");
                                        end;
                                        if PurchRcptLine."Sales Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchRcptLine."Sales Order No.");
                                        end;
                                        if PurchRcptLine."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchRcptLine."Blanket Order No.");
                                        end;
                                    until (PurchRcptLine.Next = 0) or (iLoc >= 1000);
                                end;
                            end;

                        // Purchase Invoice
                        122:
                            begin
                                PurchInvHdr.SetPosition(RecPosition);
                                PurchInvHdr.Find('=');
                                iLoc := 0;
                                if PurchInvHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchInvHdr."No.");
                                end;
                                if PurchInvHdr."Quote No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchInvHdr."Quote No.");
                                end;
                                if PurchInvHdr."Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchInvHdr."Order No.");
                                end;
                                if PurchInvHdr."Pre-Assigned No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchInvHdr."Pre-Assigned No.");
                                end;
                                PurchInvLine.Reset;
                                PurchInvLine.SetRange("Document No.", PurchInvHdr."No.");
                                if PurchInvLine.FindSet(false, false) then begin
                                    repeat
                                        // Start KVS009.mfe
                                        //                IF PurchInvLine."Order No. (Old)" <> '' THEN BEGIN
                                        if PurchInvLine."Order No." <> '' then begin
                                            //                  SetValuetoArray(ReturnValue,iLoc,PurchInvLine."Order No. (Old)");
                                            SetValuetoArray(ReturnValue, iLoc, PurchInvLine."Order No.");
                                            // Stop KVS009.mfe
                                        end;
                                        if PurchInvLine."Receipt No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchInvLine."Receipt No.");
                                        end;
                                        if PurchInvLine."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchInvLine."Blanket Order No.");
                                        end;
                                        // Start KVS012.mfe
                                        if PurchInvLine."Job No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchInvLine."Job No.");
                                        end;
                                        // Stop KVS012.mfe
                                    until (PurchInvLine.Next = 0) or (iLoc >= 1000);
                                end;
                            end;

                        // Purchase Credit Memo
                        124:
                            begin
                                PurchCrMemoHdrLoc.SetPosition(RecPosition);
                                PurchCrMemoHdrLoc.Find('=');
                                iLoc := 0;
                                if PurchCrMemoHdrLoc."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchCrMemoHdrLoc."No.");
                                end;
                                if PurchCrMemoHdrLoc."Return Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchCrMemoHdrLoc."Return Order No.");
                                end;
                                if PurchCrMemoHdrLoc."Pre-Assigned No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, PurchCrMemoHdrLoc."Pre-Assigned No.");
                                end;
                                PurchCrMemoLineLoc.Reset;
                                PurchCrMemoLineLoc.SetRange("Document No.", PurchCrMemoHdrLoc."No.");
                                if PurchCrMemoLineLoc.FindSet(false, false) then begin
                                    repeat
                                        if PurchCrMemoLineLoc."Return Shipment No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchCrMemoLineLoc."Return Shipment No.");
                                        end;
                                        if PurchCrMemoLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchCrMemoLineLoc."Blanket Order No.");
                                        end;
                                        // Start KVS009.mfe
                                        //                IF PurchCrMemoLineLoc."Order No. (Old)" <> '' THEN BEGIN
                                        //                  SetValuetoArray(ReturnValue,iLoc,PurchCrMemoLineLoc."Order No. (Old)");
                                        if PurchCrMemoLineLoc."Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, PurchCrMemoLineLoc."Order No.");
                                            // Stop KVS009.mfe
                                            // Start KVS012.mfe
                                            if PurchCrMemoLineLoc."Job No." <> '' then begin
                                                SetValuetoArray(ReturnValue, iLoc, PurchCrMemoLineLoc."Job No.");
                                            end;
                                            // Stop KVS012.mfe
                                        end;
                                    until (PurchCrMemoLineLoc.Next = 0) or (iLoc >= 1000);
                                end;
                            end;


                        // Return Shipment (Purchase)
                        6650:
                            begin
                                RetShipmHdrLoc.SetPosition(RecPosition);
                                RetShipmHdrLoc.Find('=');
                                iLoc := 0;
                                if RetShipmHdrLoc."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, RetShipmHdrLoc."No.");
                                end;
                                if RetShipmHdrLoc."Return Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, RetShipmHdrLoc."Return Order No.");
                                end;
                                ReturnShipmentLineLoc.Reset;
                                ReturnShipmentLineLoc.SetRange("Document No.", RetShipmHdrLoc."No.");
                                if ReturnShipmentLineLoc.FindSet(false, false) then begin
                                    repeat
                                        if ReturnShipmentLineLoc."Return Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, ReturnShipmentLineLoc."Return Order No.");
                                        end;
                                        if ReturnShipmentLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, ReturnShipmentLineLoc."Blanket Order No.");
                                        end;
                                    until (ReturnShipmentLineLoc.Next = 0) or (iLoc >= 1000);
                                end;
                            end;

                        // Return Receipt (Sales)
                        6660:
                            begin
                                RetRcptHdr.SetPosition(RecPosition);
                                RetRcptHdr.Find('=');
                                iLoc := 0;
                                if RetRcptHdr."No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, RetRcptHdr."No.");
                                end;
                                if RetRcptHdr."Return Order No." <> '' then begin
                                    SetValuetoArray(ReturnValue, iLoc, RetRcptHdr."Return Order No.");
                                end;
                                ReturnReceiptLineLoc.Reset;
                                ReturnReceiptLineLoc.SetRange("Document No.", RetRcptHdr."No.");
                                if ReturnReceiptLineLoc.FindSet(false, false) then begin
                                    repeat
                                        if ReturnReceiptLineLoc."Return Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, ReturnReceiptLineLoc."Return Order No.");
                                        end;
                                        if ReturnReceiptLineLoc."Blanket Order No." <> '' then begin
                                            SetValuetoArray(ReturnValue, iLoc, ReturnReceiptLineLoc."Blanket Order No.");
                                        end;
                                    until (ReturnReceiptLineLoc.Next = 0) or (iLoc >= 1000);
                                end;
                            end;

                    end;
                end;
            // stop 003         2016-04-18  HAG/rb   Vorgangsnummer mit Mehrfachwerten versorgen
            // start kfw001.mr
            '[COMPANYCONTACTNO]':
                case TableID of
                    36:
                        begin
                            SalesHeader.SetPosition(RecPosition);
                            SalesHeader.Find('=');
                            ReturnValue[1] := SalesHeader."Sell-to Contact No.";
                            if contactLoc.Get(SalesHeader."Sell-to Contact No.") then begin
                                ReturnValue[1] := contactLoc."Company No.";
                            end;
                        end;
                    38:
                        begin
                            PurchaseHeader.SetPosition(RecPosition);
                            PurchaseHeader.Find('=');
                            ReturnValue[1] := PurchaseHeader."Buy-from Contact No.";
                            if contactLoc.Get(PurchaseHeader."Buy-from Contact No.") then begin
                                ReturnValue[1] := contactLoc."Company No.";
                            end;
                        end;
                    110:
                        begin
                            SalesShipmHdr.SetPosition(RecPosition);
                            SalesShipmHdr.Find('=');
                            ReturnValue[1] := SalesShipmHdr."Sell-to Contact No.";
                            if contactLoc.Get(SalesShipmHdr."Sell-to Contact No.") then begin
                                ReturnValue[1] := contactLoc."Company No.";
                            end;
                        end;
                    112:
                        begin
                            SalesInvHdr.SetPosition(RecPosition);
                            SalesInvHdr.Find('=');
                            ReturnValue[1] := SalesInvHdr."Sell-to Contact No.";
                            if contactLoc.Get(SalesInvHdr."Sell-to Contact No.") then begin
                                ReturnValue[1] := contactLoc."Company No.";
                            end;
                        end;
                    167:
                        begin
                            jobLoc.SetPosition(RecPosition);
                            jobLoc.Find('=');
                            ReturnValue[1] := jobLoc."Bill-to Contact No.";
                            if contactLoc.Get(jobLoc."Bill-to Contact No.") then begin
                                ReturnValue[1] := contactLoc."Company No.";
                            end;
                        end;
                end;
            //Mehrfachfeld Projektnr!
            '[PROJECTNO]':
                case TableID of
                    36:
                        begin
                            SalesHeader.SetPosition(RecPosition);
                            SalesHeader.Find('=');
                            Clear(SalesLine);
                            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                            SalesLine.SetRange("Document No.", SalesHeader."No.");
                            SalesLine.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if SalesLine.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), SalesLine."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, SalesLine."Job No.");
                                            ReturnValue[iLoc] := SalesLine."Job No.";
                                        end;
                                until SalesLine.Next = 0;
                        end;
                    38:
                        begin
                            PurchaseHeader.SetPosition(RecPosition);
                            PurchaseHeader.Find('=');
                            Clear(PurchLineLoc);
                            PurchLineLoc.SetRange("Document Type", PurchaseHeader."Document Type");
                            PurchLineLoc.SetRange("Document No.", PurchaseHeader."No.");
                            PurchLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if PurchLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), PurchLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, PurchLineLoc."Job No.");
                                            ReturnValue[iLoc] := PurchLineLoc."Job No.";
                                        end;
                                until PurchLineLoc.Next = 0;
                        end;
                    110:
                        begin
                            salesShipmentHeaderLoc.SetPosition(RecPosition);
                            salesShipmentHeaderLoc.Find('=');
                            Clear(salesShipmentLineLoc);
                            salesShipmentLineLoc.SetRange("Document No.", salesShipmentHeaderLoc."No.");
                            salesShipmentLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if salesShipmentLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), salesShipmentLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, salesShipmentLineLoc."Job No.");
                                            ReturnValue[iLoc] := salesShipmentLineLoc."Job No.";
                                        end;
                                until salesShipmentLineLoc.Next = 0;
                        end;
                    112:
                        begin
                            salesInvoiceHeaderLoc.SetPosition(RecPosition);
                            salesInvoiceHeaderLoc.Find('=');
                            Clear(salesInvoiceLineLoc);
                            salesInvoiceLineLoc.SetRange("Document No.", salesInvoiceHeaderLoc."No.");
                            salesInvoiceLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if salesInvoiceLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), salesInvoiceLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, salesInvoiceLineLoc."Job No.");
                                            ReturnValue[iLoc] := salesInvoiceLineLoc."Job No.";
                                        end;
                                until salesInvoiceLineLoc.Next = 0;
                        end;
                    114:
                        begin
                            salesCrMemoHeaderLoc.SetPosition(RecPosition);
                            salesCrMemoHeaderLoc.Find('=');
                            Clear(SalesCrMemoLineLoc);
                            SalesCrMemoLineLoc.SetRange("Document No.", salesCrMemoHeaderLoc."No.");
                            SalesCrMemoLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if SalesCrMemoLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), SalesCrMemoLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, SalesCrMemoLineLoc."Job No.");
                                            ReturnValue[iLoc] := SalesCrMemoLineLoc."Job No.";
                                        end;
                                until SalesCrMemoLineLoc.Next = 0;
                        end;
                    120:
                        begin
                            PurchRcptHeaderLoc.SetPosition(RecPosition);
                            PurchRcptHeaderLoc.Find('=');
                            Clear(PurchRcptLineLoc);
                            PurchRcptLineLoc.SetRange("Document No.", PurchRcptHeaderLoc."No.");
                            PurchRcptLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if PurchRcptLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), PurchRcptLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, PurchRcptLineLoc."Job No.");
                                            ReturnValue[iLoc] := PurchRcptLineLoc."Job No.";
                                        end;
                                until PurchRcptLineLoc.Next = 0;
                        end;
                    122:
                        begin
                            PurchInvHeaderLoc.SetPosition(RecPosition);
                            PurchInvHeaderLoc.Find('=');
                            Clear(purchInvLineLoc);
                            purchInvLineLoc.SetRange("Document No.", PurchInvHeaderLoc."No.");
                            purchInvLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if purchInvLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), purchInvLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, purchInvLineLoc."Job No.");
                                            ReturnValue[iLoc] := purchInvLineLoc."Job No.";
                                        end;
                                until purchInvLineLoc.Next = 0;
                        end;
                    124:
                        begin
                            PurchCrMemoHeaderLoc.SetPosition(RecPosition);
                            PurchCrMemoHeaderLoc.Find('=');
                            Clear(PurchCrMemoLineLoc);
                            PurchCrMemoLineLoc.SetRange("Document No.", PurchCrMemoHeaderLoc."No.");
                            PurchCrMemoLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if PurchCrMemoLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), PurchCrMemoLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, PurchCrMemoLineLoc."Job No.");
                                            ReturnValue[iLoc] := PurchCrMemoLineLoc."Job No.";
                                        end;
                                until PurchCrMemoLineLoc.Next = 0;
                        end;
                    5107:
                        begin
                            salesHeaderArchiveLoc.SetPosition(RecPosition);
                            salesHeaderArchiveLoc.Find('=');
                            Clear(salesLineArchiveLoc);
                            salesLineArchiveLoc.SetRange("Document Type", salesHeaderArchiveLoc."Document Type");
                            salesLineArchiveLoc.SetRange("Document No.", salesHeaderArchiveLoc."No.");
                            salesLineArchiveLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if salesLineArchiveLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), salesLineArchiveLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, salesLineArchiveLoc."Job No.");
                                            ReturnValue[iLoc] := salesLineArchiveLoc."Job No.";
                                        end;
                                until salesLineArchiveLoc.Next = 0;
                        end;
                    5109:
                        begin
                            purchaseHeaderArchiveLoc.SetPosition(RecPosition);
                            purchaseHeaderArchiveLoc.Find('=');
                            Clear(purchaseLineArchiveLoc);
                            purchaseLineArchiveLoc.SetRange("Document Type", purchaseHeaderArchiveLoc."Document Type");
                            purchaseLineArchiveLoc.SetRange("Document No.", purchaseHeaderArchiveLoc."No.");
                            purchaseLineArchiveLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if purchaseLineArchiveLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), purchaseLineArchiveLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, purchaseLineArchiveLoc."Job No.");
                                            ReturnValue[iLoc] := purchaseLineArchiveLoc."Job No.";
                                        end;
                                until purchaseLineArchiveLoc.Next = 0;
                        end;
                    5050264:
                        begin
                            TEPostedAccountLoc.SetPosition(RecPosition);
                            TEPostedAccountLoc.Find('=');
                            Clear(TEPostedPartAccountLoc);
                            TEPostedPartAccountLoc.SetRange("Account No.", TEPostedAccountLoc."No.");
                            TEPostedPartAccountLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if TEPostedPartAccountLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), TEPostedPartAccountLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, TEPostedPartAccountLoc."Job No.");
                                            ReturnValue[iLoc] := TEPostedPartAccountLoc."Job No.";
                                        end;
                                until TEPostedPartAccountLoc.Next = 0;
                        end;
                    5050265:
                        begin
                            TEPostedPartAccountLoc.SetPosition(RecPosition);
                            TEPostedPartAccountLoc.Find('=');
                            Clear(TEPostedPartAccountLineLoc);
                            TEPostedPartAccountLineLoc.SetRange("Account No.", TEPostedPartAccountLoc."Account No.");
                            TEPostedPartAccountLineLoc.SetRange("Part Account No.", TEPostedPartAccountLoc."Part Account No.");
                            TEPostedPartAccountLineLoc.SetFilter("Job No.", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if TEPostedPartAccountLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), TEPostedPartAccountLineLoc."Job No.") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, TEPostedPartAccountLineLoc."Job No.");
                                            ReturnValue[iLoc] := TEPostedPartAccountLineLoc."Job No.";
                                        end;
                                until TEPostedPartAccountLineLoc.Next = 0;
                        end;
                    5050254:
                        begin
                            TEAccountLoc.SetPosition(RecPosition);
                            TEAccountLoc.Find('=');
                            Clear(TEPartAccountLoc);
                            TEPartAccountLoc.SetRange("Account No.", TEAccountLoc."No.");
                            TEPartAccountLoc.SetFilter("Job No./Customer", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if TEPartAccountLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), TEPartAccountLoc."Job No./Customer") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, TEPartAccountLoc."Job No./Customer");
                                            ReturnValue[iLoc] := TEPartAccountLoc."Job No./Customer";
                                        end;
                                until TEPartAccountLoc.Next = 0;
                        end;
                    5050255:
                        begin
                            TEPartAccountLoc.SetPosition(RecPosition);
                            TEPartAccountLoc.Find('=');
                            Clear(TEPartAccountLineLoc);
                            TEPartAccountLineLoc.SetRange("Account No.", TEPartAccountLoc."Account No.");
                            TEPartAccountLineLoc.SetRange("Part Account No.", TEPartAccountLoc."Part Account No.");
                            TEPartAccountLineLoc.SetFilter("Job No./Customer", '<>%1', '');
                            iLoc := 0;
                            jobNoTestLoc := '';
                            if TEPartAccountLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        if (StrPos(Format(jobNoTestLoc), TEPartAccountLineLoc."Job No./Customer") = 0) then begin
                                            jobNoTestLoc := StrSubstNo('%1%2;', jobNoTestLoc, TEPartAccountLineLoc."Job No./Customer");
                                            ReturnValue[iLoc] := TEPartAccountLineLoc."Job No./Customer";
                                        end;
                                until TEPartAccountLineLoc.Next = 0;
                        end;
                end;
            '[DOCTYPE]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        36:
                            begin
                                SalesHeader.SetPosition(RecPosition);
                                if SalesHeader.Find('=') then begin
                                    case SalesHeader."Document Type" of
                                        SalesHeader."Document Type"::Invoice:
                                            begin
                                                ReturnValue[1] := 'Ausgangsrechnung';
                                            end;
                                        SalesHeader."Document Type"::"Credit Memo":
                                            begin
                                                ReturnValue[1] := 'Ausgangsgutschrift';
                                            end;
                                        SalesHeader."Document Type"::Quote:
                                            begin
                                                ReturnValue[1] := 'Ausgangsangebot';
                                            end;
                                        SalesHeader."Document Type"::Order:
                                            begin
                                                ReturnValue[1] := 'Auftragsbestätigung';
                                            end;
                                        SalesHeader."Document Type"::"Blanket Order":
                                            begin
                                                ReturnValue[1] := 'Rahmenauftrag';
                                            end;
                                        SalesHeader."Document Type"::"Return Order":
                                            begin
                                                ReturnValue[1] := 'Rücknahme';
                                            end;
                                    end;
                                end;
                            end;
                        38:
                            begin
                                purchaseHeaderLoc.SetPosition(RecPosition);
                                if purchaseHeaderLoc.Find('=') then begin
                                    case purchaseHeaderLoc."Document Type" of
                                        purchaseHeaderLoc."Document Type"::Invoice:
                                            begin
                                                ReturnValue[1] := 'Eingangsrechnung';
                                            end;
                                        purchaseHeaderLoc."Document Type"::"Credit Memo":
                                            begin
                                                ReturnValue[1] := 'Eingangsgutschrift';
                                            end;
                                        purchaseHeaderLoc."Document Type"::Quote:
                                            begin
                                                ReturnValue[1] := 'Eingangsangebot';
                                            end;
                                        purchaseHeaderLoc."Document Type"::Order:
                                            begin
                                                ReturnValue[1] := 'Bestellung';
                                            end;
                                        purchaseHeaderLoc."Document Type"::"Blanket Order":
                                            begin
                                                ReturnValue[1] := 'Rahmenbestellung';
                                            end;
                                    end;
                                end;
                            end;
                        5107:
                            begin
                                salesHeaderArchiveLoc.SetPosition(RecPosition);
                                if salesHeaderArchiveLoc.Find('=') then begin
                                    case salesHeaderArchiveLoc."Document Type" of
                                        salesHeaderArchiveLoc."Document Type"::Quote:
                                            begin
                                                ReturnValue[1] := 'Ausgangsangebot';
                                            end;
                                        salesHeaderArchiveLoc."Document Type"::Order:
                                            begin
                                                ReturnValue[1] := 'Auftragsbestätigung';
                                            end;
                                        salesHeaderArchiveLoc."Document Type"::"Blanket Order":
                                            begin
                                                ReturnValue[1] := 'Rahmenauftrag';
                                            end;
                                        salesHeaderArchiveLoc."Document Type"::"Return Order":
                                            begin
                                                ReturnValue[1] := 'Rücknahme';
                                            end;
                                    end;
                                end;
                            end;
                        5109:
                            begin
                                purchaseHeaderArchiveLoc.SetPosition(RecPosition);
                                if purchaseHeaderArchiveLoc.Find('=') then begin
                                    case purchaseHeaderArchiveLoc."Document Type" of
                                        purchaseHeaderArchiveLoc."Document Type"::Quote:
                                            begin
                                                ReturnValue[1] := 'Eingangsangebot';
                                            end;
                                        purchaseHeaderArchiveLoc."Document Type"::Order:
                                            begin
                                                ReturnValue[1] := 'Bestellung';
                                            end;
                                        purchaseHeaderArchiveLoc."Document Type"::"Blanket Order":
                                            begin
                                                ReturnValue[1] := 'Rahmenbestellung';
                                            end;
                                    end;
                                end;
                            end;
                        110:
                            begin
                                ReturnValue[1] := 'Ausgangslieferung';
                            end;
                        112:
                            begin
                                ReturnValue[1] := 'Ausgangsrechnung';
                            end;
                        114:
                            begin
                                ReturnValue[1] := 'Ausgangsgutschrift';
                            end;
                        122:
                            begin
                                ReturnValue[1] := 'Eingangsrechnung';
                            end;
                        124:
                            begin
                                ReturnValue[1] := 'Eingangsgutschrift';
                            end;
                    end;
                end;
            '[DOCNO]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        122:
                            begin
                                PurchInvHeaderLoc.SetPosition(RecPosition);
                                if PurchInvHeaderLoc.Find('=') then begin
                                    if PurchInvHeaderLoc."Pre-Assigned No." <> '' then begin
                                        ReturnValue[1] := PurchInvHeaderLoc."Pre-Assigned No.";
                                    end else begin
                                        ReturnValue[1] := PurchInvHeaderLoc."Order No.";
                                    end;
                                end;
                            end;
                        112:
                            begin
                                salesInvoiceHeaderLoc.SetPosition(RecPosition);
                                if salesInvoiceHeaderLoc.Find('=') then begin
                                    if salesInvoiceHeaderLoc."Pre-Assigned No." <> '' then begin
                                        ReturnValue[1] := salesInvoiceHeaderLoc."Pre-Assigned No.";
                                    end else begin
                                        ReturnValue[1] := salesInvoiceHeaderLoc."Order No.";
                                    end;
                                end;
                            end;
                    end;
                end;
            '[VENDORNO]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        5050254:
                            begin
                                TEAccountLoc.SetPosition(RecPosition);
                                if TEAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEAccountLoc."Employee-No.") then begin
                                        ReturnValue[1] := TEEmployeeLoc."Vendor No.";
                                    end;
                                end;
                            end;
                        5050255:
                            begin
                                TEPartAccountLoc.SetPosition(RecPosition);
                                if TEPartAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPartAccountLoc."Employee No.") then begin
                                        ReturnValue[1] := TEEmployeeLoc."Vendor No.";
                                    end;
                                end;
                            end;
                        5050264:
                            begin
                                TEPostedAccountLoc.SetPosition(RecPosition);
                                if TEPostedAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPostedAccountLoc."Employee-No.") then begin
                                        ReturnValue[1] := TEEmployeeLoc."Vendor No.";
                                    end;
                                end;
                            end;
                        5050265:
                            begin
                                TEPostedPartAccountLoc.SetPosition(RecPosition);
                                if TEPostedPartAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPostedPartAccountLoc."Employee No.") then begin
                                        ReturnValue[1] := TEEmployeeLoc."Vendor No.";
                                    end;
                                end;
                            end;
                    end;
                end;
            '[VENDORNAME]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        5050254:
                            begin
                                TEAccountLoc.SetPosition(RecPosition);
                                if TEAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEAccountLoc."Employee-No.") then begin
                                        if Kreditor.Get(TEEmployeeLoc."Vendor No.") then begin
                                            ReturnValue[1] := Kreditor.Name;
                                        end;
                                    end;
                                end;
                            end;
                        5050255:
                            begin
                                TEPartAccountLoc.SetPosition(RecPosition);
                                if TEPartAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPartAccountLoc."Employee No.") then begin
                                        if Kreditor.Get(TEEmployeeLoc."Vendor No.") then begin
                                            ReturnValue[1] := Kreditor.Name;
                                        end;
                                    end;
                                end;
                            end;
                        5050264:
                            begin
                                TEPostedAccountLoc.SetPosition(RecPosition);
                                if TEPostedAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPostedAccountLoc."Employee-No.") then begin
                                        if Kreditor.Get(TEEmployeeLoc."Vendor No.") then begin
                                            ReturnValue[1] := Kreditor.Name;
                                        end;
                                    end;
                                end;
                            end;
                        5050265:
                            begin
                                TEPostedPartAccountLoc.SetPosition(RecPosition);
                                if TEPostedPartAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPostedPartAccountLoc."Employee No.") then begin
                                        if Kreditor.Get(TEEmployeeLoc."Vendor No.") then begin
                                            ReturnValue[1] := Kreditor.Name;
                                        end;
                                    end;
                                end;
                            end;
                    end;
                end;
            '[TRAVELBARCODE]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        5050264:
                            begin
                                TEPostedAccountLoc.SetPosition(RecPosition);
                                if TEPostedAccountLoc.Find('=') then begin
                                    ReturnValue[1] := Format(TEPostedAccountLoc."No.") + Format('0')
                                end;
                            end;
                        5050265:
                            begin
                                TEPostedPartAccountLoc.SetPosition(RecPosition);
                                if TEPostedPartAccountLoc.Find('=') then begin
                                    if TEEmployeeLoc.Get(TEPostedPartAccountLoc."Employee No.") then begin
                                        ReturnValue[1] := Format(TEPostedPartAccountLoc."Account No.") + Format(TEPostedPartAccountLoc."Travel No.")
                                    end;
                                end;
                            end;
                    end;
                end;
            '[BARCODEFLAG]':
                begin
                    barcodeFlagLoc.SetRange(TableID, TableID);
                    barcodeFlagLoc.SetRange(Position, RecPosition);
                    barcodeFlagLoc.SetRange(SessionID, SessionId);
                    if barcodeFlagLoc.FindFirst then begin
                        ReturnValue[1] := barcodeFlagLoc.Barcode;
                        barcodeFlagLoc.Delete;
                    end else begin
                        ReturnValue[1] := '';
                    end;
                end;
            // stop kfw001.mr
            // start kfw002.mr
            '[EXTPURCHDOCNO]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        38:
                            begin
                                PurchaseHeader.SetPosition(RecPosition);
                                PurchaseHeader.Find('=');
                                if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Credit Memo" then
                                    ReturnValue[1] := PurchaseHeader."Vendor Cr. Memo No."
                                else
                                    ReturnValue[1] := PurchaseHeader."Vendor Invoice No.";
                            end;
                    end;
                end;
            // stop kfw002.mr
            // Start KVS002.mfe
            '[GETGDEBNO]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        50034:
                            begin
                                GuaranteeStatementLoc.SetPosition(RecPosition);
                                GuaranteeStatementLoc.Find('=');
                                if GuaranteeStatementLoc.Type = GuaranteeStatementLoc.Type::Customer then
                                    ReturnValue[1] := GuaranteeStatementLoc."Cust. Vend. No."
                                else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            '[GETGDEBNAME]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        50034:
                            begin
                                GuaranteeStatementLoc.SetPosition(RecPosition);
                                GuaranteeStatementLoc.Find('=');
                                if GuaranteeStatementLoc.Type = GuaranteeStatementLoc.Type::Customer then
                                    ReturnValue[1] := GuaranteeStatementLoc."Cust. Vend. Name"
                                else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            '[GETGKREDNO]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        50034:
                            begin
                                GuaranteeStatementLoc.SetPosition(RecPosition);
                                GuaranteeStatementLoc.Find('=');
                                if GuaranteeStatementLoc.Type = GuaranteeStatementLoc.Type::Vendor then
                                    ReturnValue[1] := GuaranteeStatementLoc."Cust. Vend. No."
                                else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            '[GETGKREDNAME]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        50034:
                            begin
                                GuaranteeStatementLoc.SetPosition(RecPosition);
                                GuaranteeStatementLoc.Find('=');
                                if GuaranteeStatementLoc.Type = GuaranteeStatementLoc.Type::Vendor then
                                    ReturnValue[1] := GuaranteeStatementLoc."Cust. Vend. Name"
                                else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            // Stop KVS002.mfe

            // Start KVS003
            '[TIMESHEETYEAR]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        951:
                            begin
                                TimeSheetLineLoc.SetPosition(RecPosition);
                                TimeSheetLineLoc.Find('=');
                                if TimeSheetLineLoc."Time Sheet Starting Date" <> 0D then begin
                                    TimeSheetStartDateLoc := TimeSheetLineLoc."Time Sheet Starting Date";
                                    ReturnValue[1] := Format(TimeSheetStartDateLoc, 0, '<Week Year4>');
                                end else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            '[TIMESHEETWEEK]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        951:
                            begin
                                TimeSheetLineLoc.SetPosition(RecPosition);
                                TimeSheetLineLoc.Find('=');
                                if TimeSheetLineLoc."Time Sheet Starting Date" <> 0D then begin
                                    TimeSheetStartDateLoc := TimeSheetLineLoc."Time Sheet Starting Date";
                                    ReturnValue[1] := Format(TimeSheetStartDateLoc, 0, '<Week>');
                                end else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            '[GETRESOURCENAME]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        951:
                            begin
                                TimeSheetLineLoc.SetPosition(RecPosition);
                                TimeSheetLineLoc.Find('=');
                                Clear(TimeSheetHeaderLoc);
                                TimeSheetHeaderLoc.SetRange("No.", TimeSheetLineLoc."Time Sheet No.");
                                if TimeSheetHeaderLoc.FindFirst then begin
                                    ResourceLoc.Reset;
                                    ResourceLoc.SetRange("No.", TimeSheetHeaderLoc."Resource No.");
                                    if ResourceLoc.FindFirst then begin
                                        ReturnValue[1] := ResourceLoc.Name;
                                    end else
                                        ReturnValue[1] := '';
                                end;
                            end;
                    end;
                end;
            // Stop KVS003
            // Start KVS006
            '[GETJOBSTIMESHEET]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        951:
                            begin
                                TimeSheetLineLoc.SetPosition(RecPosition);
                                TimeSheetLineLoc.Find('=');
                                Clear(TimeSheetLine2Loc);
                                TimeSheetLine2Loc.SetRange("Time Sheet No.", TimeSheetLineLoc."Time Sheet No.");
                                iLoc := 0;
                                if TimeSheetLine2Loc.FindFirst then begin
                                    repeat
                                        iLoc += 1;
                                        if iLoc <= 1000 then
                                            ReturnValue[iLoc] := TimeSheetLine2Loc."Job No.";
                                    until TimeSheetLine2Loc.Next = 0;
                                end else begin
                                    ReturnValue[1] := '';
                                end;
                            end;
                    end;
                end;
            // Stop KVS006
            // Start KVS007
            '[GETPERIODOFNOT]':
                begin
                    ReturnValue[1] := '';
                    case TableID of
                        5628:
                            begin
                                InsuranceLoc.SetPosition(RecPosition);
                                InsuranceLoc.Find('=');
                                if Format(InsuranceLoc."Period of Notice") <> '' then
                                    ReturnValue[1] := Format(InsuranceLoc."Period of Notice")
                                else
                                    ReturnValue[1] := '';
                            end;
                    end;
                end;
            // Stop KVS007
            // start kvs001.mfe + KVS005.mfe +KVS008.mfe
            '[ADVPLANNO]':
                case TableID of
                    112:
                        begin
                            salesInvoiceHeaderLoc.SetPosition(RecPosition);
                            salesInvoiceHeaderLoc.Find('=');
                            Clear(salesInvoiceLineLoc);
                            salesInvoiceLineLoc.SetRange("Document No.", salesInvoiceHeaderLoc."No.");
                            salesInvoiceLineLoc.SetFilter("Entry No. Planning Entry", '<>%1', 0);
                            iLoc := 0;
                            if salesInvoiceLineLoc.FindSet then
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        SetValuetoArray(ReturnValue, iLoc, Format(salesInvoiceLineLoc."Entry No. Planning Entry"));
                                until salesInvoiceLineLoc.Next = 0;
                        end;
                    50034:
                        begin
                            GuaranteeStatementLoc.SetPosition(RecPosition);
                            GuaranteeStatementLoc.Find('=');
                            Clear(AdvancePlanningEntryLoc);
                            AdvancePlanningEntryLoc.SetRange("Guarantee Statement No.", GuaranteeStatementLoc."No.");
                            iLoc := 0;
                            if AdvancePlanningEntryLoc.FindSet then begin
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        SetValuetoArray(ReturnValue, iLoc, Format(AdvancePlanningEntryLoc."Entry No."));
                                until AdvancePlanningEntryLoc.Next = 0;
                            end;
                        end;
                    67420:
                        begin
                            AdvancePlanningEntryLoc.SetPosition(RecPosition);
                            AdvancePlanningEntryLoc.Find('=');
                            Clear(AdvancePlanningEntry2Loc);
                            AdvancePlanningEntry2Loc.SetRange("Job No.", AdvancePlanningEntryLoc."Job No.");
                            AdvancePlanningEntry2Loc.SetRange("Source Type", AdvancePlanningEntryLoc."Source Type");
                            AdvancePlanningEntry2Loc.SetRange("Customer Reference No.", AdvancePlanningEntryLoc."Customer Reference No.");
                            iLoc := 0;
                            if AdvancePlanningEntry2Loc.FindSet then begin
                                repeat
                                    iLoc += 1;
                                    if iLoc <= 1000 then
                                        SetValuetoArray(ReturnValue, iLoc, Format(AdvancePlanningEntry2Loc."Entry No."));
                                until AdvancePlanningEntry2Loc.Next = 0;
                            end;
                        end;
                    else
                        ReturnValue[1] := '';
                end;
            // stop kvs001.mfe + KVS005.mfe + KVS008.mfe
            // start kvs009.kha
            '[GETWORKPACKAGECODES]':
                begin
                    SeparatorLoc := ';';
                    WorkNoStringLoc := SessionManagementLoc.GetWorkNo();
                    iLoc := 0;
                    foreach WorkNoLoc in WorkNoStringLoc.Split(SeparatorLoc.ToCharArray()) do begin
                        iLoc += 1;
                        ReturnValue[iLoc] := WorkNoLoc;
                    end;
                end;
                // stop kvs009.kha
        end;
        // Call Publisher to Expand the Request
        OnAfterGetAlternativeValue(EntryNo, TableID, RecPosition, Object, "Archive/Query", FileName, BatchCode, ReturnValue);
        // Stop KVS004.tme

    end;

    [Scope('Internal')]
    procedure GetAlternativeValueDA(EntryNo: Integer; TableID: Integer; RecPosition: Text[1024]; "Object": Option Index,"Report",Scan,File,Image,Tray,"Print Document"; "Archive/Query": Option Archive,"Query"; FileName: Text[1024]; BatchCode: Code[10]; var FieldArray: array[4, 100] of Variant; FieldCount: Integer; var ReturnValue: Variant)
    var
        SaperionBridge: Codeunit ECMBridge;
        RecRef: RecordRef;
        FldRef: FieldRef;
        ArchiveSetup: Record "ECMBridge Setup";
        txvalue1: Text[255];
        dtvalue: DateTime;
        day: Text[30];
        month: Text[30];
        year: Text[30];
        FldMapHeader: Record "Fieldmapping Header";
        FldRefLoc: FieldRef;
        OptionNoLoc: Integer;
        DocTypeTranslationLoc: Record "DocType Translation";
    begin
        case Code of
            '[GETCATEGORY]':
                begin
                    FldMapHeader.SetRange("Entry No.", EntryNo);
                    FldMapHeader.FindFirst();
                    if FldMapHeader."ECMBridge Schema" = '' then
                        ReturnValue := ''
                    else begin
                        ReturnValue := FldMapHeader."ECMBridge Schema";
                        if FldMapHeader."Field No. Schema Extension" <> 0 then begin
                            RecRef.Open(TableID);
                            RecRef.SetPosition(RecPosition);
                            RecRef.Find('=');
                            FldRefLoc := RecRef.Field(FldMapHeader."Field No. Schema Extension");
                            OptionNoLoc := FldRefLoc.Value;
                            DocTypeTranslationLoc.Init;
                            DocTypeTranslationLoc.SetRange("Table ID", TableID);
                            DocTypeTranslationLoc.SetRange("Document Type", OptionNoLoc);
                            if DocTypeTranslationLoc.FindFirst then
                                ReturnValue := FldMapHeader."ECMBridge Schema" + '/' + DocTypeTranslationLoc."Schema Extension";
                            ;
                        end;
                    end;
                end;
            '[DATETIME]':
                ReturnValue := Format(CurrentDateTime);
            '[TIME]':
                ReturnValue := Format(Time);
            '[TABLENAME]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Find('=');
                    ReturnValue := RecRef.Name;
                    RecRef.Close;
                end;
            '[TABLECAPTION]':
                begin
                    RecRef.Open(TableID);
                    RecRef.SetPosition(RecPosition);
                    RecRef.Find('=');
                    ReturnValue := RecRef.Caption;
                    RecRef.Close;
                end;

            '[TODAY]':
                begin
                    dtvalue := CurrentDateTime;
                    day := Format(Date2DMY(DT2Date(dtvalue), 1));
                    if StrLen(day) < 2 then
                        day := '0' + day;
                    month := Format(Date2DMY(DT2Date(dtvalue), 2));
                    if StrLen(month) < 2 then
                        month := '0' + month;
                    year := Format(Date2DMY(DT2Date(dtvalue), 3));
                    //002.HAG/kh, start
                    case WindowsLanguage of
                        1031, 3079, 2055:
                            begin
                                txvalue1 := day + '.' + month + '.' + year;
                            end;
                        1036, 1040:
                            begin
                                txvalue1 := day + '/' + month + '/' + year;
                            end;
                        else begin
                                txvalue1 := month + '/' + day + '/' + year;
                            end;
                    end;
                    //002.HAG/kh, end
                    ReturnValue := txvalue1;
                end;
            '[WORKDATE]':
                ReturnValue := Format(WorkDate);
            '[USERID]':
                ReturnValue := Format(UserId);
            '[BARCODE]':
                ReturnValue := Format(SaperionBridge.GetActualBarcode);
            '[COMPANYNAME]':
                begin
                    ArchiveSetup.Get;
                    txvalue1 := ArchiveSetup."Company Name Direct Access";
                    if txvalue1 = '' then
                        txvalue1 := ArchiveSetup."Company Name";
                    if txvalue1 = '' then
                        txvalue1 := CompanyName;
                    ReturnValue := txvalue1;
                end;

        end;
    end;

    local procedure SetValuetoArray(var ReturnValueVar: array[2000] of Text; var iVar: Integer; NewValuePar: Text)
    var
        jLoc: Integer;
        ValueExistsLoc: Boolean;
    begin
        // Start KVS004.tme
        // Filled Returnvaluearray from function GetAlternativeValue
        if NewValuePar = '' then begin
            exit;
        end;
        ValueExistsLoc := false;
        for jLoc := 1 to iVar do begin
            if ReturnValueVar[jLoc] = NewValuePar then begin
                ValueExistsLoc := true;
            end;
        end;
        if (ValueExistsLoc = false) then begin
            iVar += 1;
            ReturnValueVar[iVar] := NewValuePar;
        end;
        // Stop KVS004.tme
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetAlternativeValue(EntryNo: Integer; TableID: Integer; RecPosition: Text[1024]; "Object": Option Index,"Report",Scan,File,Image,Tray,"Print Document"; "Archive/Query": Option Archive,"Query"; FileName: Text[1024]; BatchCode: Code[10]; var ReturnValue: array[2000] of Text)
    begin
    end;
}

