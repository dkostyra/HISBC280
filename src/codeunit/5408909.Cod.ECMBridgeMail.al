codeunit 5408909 "HISECMBridge Mail"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit to manage Generation of E-Mail based on a selected Document
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2015-06-11  HAG/kh              Create codeunit
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION med
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo  Description
    // ---------------------------------------------------------------
    // 001 2019-06-26  CJ   5511  Merge to NAV14, use new Version of Nav.Integration.Office.Outlook


    trigger OnRun()
    begin
    end;

    var
        Text001: Label 'No registered e-mail addresses found for this %1.';
        [RunOnClient]
        OutlookMessageHelper: DotNet IOutlookMessage;

    [Scope('Internal')]
    procedure InitializeFrom(OutlookMessageHelperInstance: DotNet IOutlookMessage)
    begin
        OutlookMessageHelper := OutlookMessageHelperInstance;
    end;

    [Scope('Internal')]
    procedure NewMessage(ToAddresses: Text; CcAddresses: Text; Subject: Text; Body: Text; AttachFilenames: array[100] of Text; ShowNewMailDialogOnSend: Boolean): Boolean
    var
        index: Integer;
    begin
        Initialize;

        OutlookMessageHelper.Recipients := ToAddresses;
        OutlookMessageHelper.CarbonCopyRecipients := CcAddresses;
        OutlookMessageHelper.Subject := Subject;
        OutlookMessageHelper.BodyFormat := 2;
        OutlookMessageHelper.ShowNewMailDialogOnSend := ShowNewMailDialogOnSend;

        AddBodyline(Body);
        for index := 1 to 100 do begin
            if AttachFilenames[index] <> '' then
                AttachFile(AttachFilenames[index]);
        end;

        exit(Send);
    end;

    [Scope('Internal')]
    procedure AddBodyline(TextLine: Text): Boolean
    begin
        Initialize;

        if TextLine <> '' then
            OutlookMessageHelper.Body.Append(TextLine);
        exit(true);
    end;

    [Scope('Internal')]
    procedure AttachFile(Filename: Text)
    begin
        Initialize;

        if Filename <> '' then
            OutlookMessageHelper.AttachmentFileNames.Add(Filename);
    end;

    [Scope('Internal')]
    procedure Send(): Boolean
    begin
        Initialize;
        exit(OutlookMessageHelper.Send);
    end;

    [Scope('Internal')]
    procedure GetErrorDesc(): Text
    begin
        Initialize;
        if not IsNull(OutlookMessageHelper.LastException) then
            exit(OutlookMessageHelper.LastException.Message);
    end;

    [Scope('Internal')]
    procedure CollectAddresses(ContactNo: Code[20]; var ContactThrough: Record "Communication Method"; ShowAddresses: Boolean): Text[260]
    var
        Contact: Record Contact;
    begin
        ContactThrough.Reset;
        ContactThrough.DeleteAll;
        if not Contact.Get(ContactNo) then
            exit;

        CollectContactAddresses(ContactThrough, ContactNo);

        // Get linked Company Addresses
        if (Contact.Type = Contact.Type::Person) and (Contact."Company No." <> '') then
            CollectContactAddresses(ContactThrough, Contact."Company No.");

        if ShowAddresses then
            if ContactThrough.Find('-') then begin
                if PAGE.RunModal(PAGE::"Contact Through", ContactThrough) = ACTION::LookupOK then
                    exit(ContactThrough."E-Mail");
            end else
                Error(Text001, Contact.TableCaption);
    end;

    local procedure TrimCode("Code": Code[20]) TrimString: Text[20]
    begin
        TrimString := CopyStr(Code, 1, 1) + LowerCase(CopyStr(Code, 2, StrLen(Code) - 1));
    end;

    [Scope('Internal')]
    procedure ValidateEmail(var ContactThrough: Record "Communication Method"; EMail: Text) EMailExists: Boolean
    begin
        with ContactThrough do begin
            Reset;
            if FindFirst then begin
                SetRange("E-Mail", CopyStr(EMail, 1, MaxStrLen("E-Mail")));
                EMailExists := not IsEmpty;
            end;
        end;
    end;

    local procedure CollectContactAddresses(var ContactThrough: Record "Communication Method"; ContactNo: Code[20])
    var
        Contact: Record Contact;
        ContAltAddr: Record "Contact Alt. Address";
        ContAltAddrDateRange: Record "Contact Alt. Addr. Date Range";
        KeyNo: Integer;
    begin
        if not Contact.Get(ContactNo) then
            exit;
        with ContactThrough do begin
            if FindLast then
                KeyNo := Key + 1
            else
                KeyNo := 1;

            if Contact."E-Mail" <> '' then begin
                Key := KeyNo;
                "Contact No." := ContactNo;
                Name := Contact.Name;
                Description := CopyStr(Contact.FieldCaption("E-Mail"), 1, MaxStrLen(Description));
                "E-Mail" := Contact."E-Mail";
                Type := Contact.Type;
                Insert;
                KeyNo := KeyNo + 1;
            end;

            // Alternative address
            ContAltAddrDateRange.SetCurrentKey("Contact No.", "Starting Date");
            ContAltAddrDateRange.SetRange("Contact No.", ContactNo);
            ContAltAddrDateRange.SetRange("Starting Date", 0D, Today);
            ContAltAddrDateRange.SetFilter("Ending Date", '>=%1|%2', Today, 0D);
            if ContAltAddrDateRange.FindSet then
                repeat
                    if ContAltAddr.Get(Contact."No.", ContAltAddrDateRange."Contact Alt. Address Code") then
                        if ContAltAddr."E-Mail" <> '' then begin
                            Key := KeyNo;
                            Description := TrimCode(ContAltAddr.Code) + ' - ' + ContAltAddr.FieldCaption("E-Mail");
                            "E-Mail" := ContAltAddr."E-Mail";
                            Type := Contact.Type;
                            Insert;
                            KeyNo := KeyNo + 1;
                        end;
                until ContAltAddrDateRange.Next = 0;
        end;
    end;

    local procedure Initialize()
    var
        [RunOnClient]
        OutlookMessageHelperInstance: DotNet OutlookMessage;
    begin
        if IsNull(OutlookMessageHelper) then
            InitializeFrom(OutlookMessageHelperInstance.OutlookMessage);
    end;
}

