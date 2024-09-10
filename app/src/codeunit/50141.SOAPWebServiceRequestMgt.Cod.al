codeunit 50141 HISSOAPWebServiceRequestMgt
{
    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        XMLDOMMgt: Codeunit "XML DOM Management";
        WebHttpClient: HttpClient;
        WebHttpRequestMessage: HttpRequestMessage;
        WebHttpResponseMessage: HttpResponseMessage;
        WebRequestHeaders: HttpHeaders;
        WebContentHeaders: HttpHeaders;
        WebHttpContent: HttpContent;
        CurrentContentType: Text;
        RestHeaders: TextBuilder;
        ContentTypeSet: Boolean;
        CannotSendRequestErr: label 'Request to %1 could not be sent by HttpClient.Send', Comment = 'Der Request an %1 konnten mit HttpClient.Send nicht gesendet werden.';
        HttpRequestFailedErr: label 'Request to %1 failed with status code %2 and ReasonPhrase %3. Json Response: %4', Comment = 'Der Request an %1 schlug fehl mit dem Status Code %2 und ReasonPhrase %3. Json Response: %4';
        SecurityUtilityNamespaceTxt: Label 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-utility-1.0.xsd', Locked = true;
        SecurityExtensionNamespaceTxt: Label 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-wssecurity-secext-1.0.xsd', Locked = true;
        SoapNamespaceTxt: Label 'http://schemas.xmlsoap.org/soap/envelope/', Locked = true;
        UsernameTokenNamespaceTxt: Label 'http://docs.oasis-open.org/wss/2004/01/oasis-200401-wss-username-token-profile-1.0#PasswordText', Locked = true;
        SchemaNamespaceTxt: Label 'http://www.w3.org/2001/XMLSchema', Locked = true;
        SchemaInstanceNamespaceTxt: Label 'http://www.w3.org/2001/XMLSchema-instance', Locked = true;


    [NonDebuggable]
    procedure Initialize(URI: Text; User: Text; BasisAuth: Boolean; SOAPAction: Text; IsZerberusTransaction: Boolean; Password: Text; ContentType: Text)
    begin
        WebHttpRequestMessage.Method := 'POST';
        WebHttpRequestMessage.SetRequestUri(URI);
        WebHttpRequestMessage.GetHeaders(WebRequestHeaders);
        SetAuthentification(User + ':' + Password, BasisAuth);
        if SOAPAction <> '' then
            AddRequestHeader('SOAPAction', SOAPAction);
        SAPInterfaceSetup.Get();
        if SAPInterfaceSetup."Sanction check active" AND IsZerberusTransaction then
            SetContentType(ContentType);
    end;

    procedure AddRequestHeader(HeaderKey: Text; HeaderValue: Text)
    begin
        RestHeaders.AppendLine(HeaderKey + ': ' + HeaderValue);

        WebRequestHeaders.Add(HeaderKey, HeaderValue);
    end;

    procedure AddBody(Body: Text)
    begin
        WebHttpContent.WriteFrom(Body);
    end;

    procedure SetContentType(ContentType: Text)
    begin
        CurrentContentType := ContentType;

        WebHttpContent.GetHeaders(WebContentHeaders);
        if WebContentHeaders.Contains('Content-Type') then
            WebContentHeaders.Remove('Content-Type');
        WebContentHeaders.Add('Content-Type', ContentType);
    end;

    [NonDebuggable]
    procedure SetAuthentification(Token: Text; BasicAuth: Boolean)
    var
        Base64Convert: codeunit "Base64 Convert";
        AuthorizationString: TextBuilder;
    begin
        if BasicAuth then
            AddRequestHeader('Authorization', 'Basic ' + Base64Convert.ToBase64(Token))
        else begin
            AuthorizationString.Append('Bearer ');
            AuthorizationString.Append(Token);
            AddRequestHeader('Authorization', AuthorizationString.ToText());
        end;
    end;

    procedure Send(DoCommit: Boolean; Timeout: Duration)
    var
        StartDateTime: DateTime;
        TotalDuration: Duration;
        SendSuccess: Boolean;
    begin
        if ContentTypeSet then
            WebHttpRequestMessage.Content(WebHttpContent);

        OnBeforeSend(WebHttpRequestMessage, WebHttpResponseMessage);
        StartDateTime := CurrentDateTime();
        WebHttpClient.Timeout(Timeout);
        SendSuccess := WebHttpClient.Send(WebHttpRequestMessage, WebHttpResponseMessage);
        TotalDuration := CurrentDateTime() - StartDateTime;
        OnAfterSend(WebHttpRequestMessage, WebHttpResponseMessage);

        Log(StartDateTime, TotalDuration, DoCommit);

        if SendSuccess then begin
            if not WebHttpResponseMessage.IsSuccessStatusCode() then
                Error(HttpRequestFailedErr, WebHttpRequestMessage.GetRequestUri(), GetHttpStatusCode(), GetResponseReasonPhrase(), GetResponseContent());
        end else
            Error(CannotSendRequestErr, WebHttpRequestMessage.GetRequestUri());
    end;

    procedure GetResponseContent(): Text
    var
        ResponseText: Text;
    begin
        WebHttpResponseMessage.Content.ReadAs(ResponseText);
        exit(ResponseText);
    end;

    procedure GetResponseContentAsStream(var ResponseInStream: InStream)
    begin
        WebHttpResponseMessage.Content.ReadAs(ResponseInStream);
    end;

    procedure GetResponseContent(Encoding: TextEncoding): Text
    var
        ResponseTempBlob: codeunit "Temp Blob";
        ResponseInStream: InStream;
        ResponseText: Text;
    begin
        ResponseInStream := ResponseTempBlob.CreateInStream(Encoding);
        WebHttpResponseMessage.Content.ReadAs(ResponseInStream);
        ResponseInStream.ReadText(ResponseText);
        exit(ResponseText);
    end;

    procedure GetResponseReasonPhrase(): Text
    begin
        exit(WebHttpResponseMessage.ReasonPhrase());
    end;

    procedure GetHttpStatusCode(): Integer
    begin
        exit(WebHttpResponseMessage.HttpStatusCode());
    end;


    // Use to log all web service calls
    local procedure Log(StartDateTime: DateTime; TotalDuration: Duration; DoCommit: Boolean)
    /*
    var
        WebServiceLog: Record "HISWebServiceLog";
        RestTempBlob: codeunit "Temp Blob";
        ResponseTempBlob: codeunit "Temp Blob";
        RestInStream: InStream;
        ResponseInStream: InStream;
        ResponseOutStream: OutStream;
    */
    begin
        /*        
        if not SAPInterfaceSetup.WebServiceLogActive then
            exit;

        RestTempBlob.CreateInStream(RestInStream, TextEncoding::UTF8);
        WebHttpContent.ReadAs(RestInStream);

        ResponseTempBlob.CreateInStream(ResponseInStream, TextEncoding::UTF8);
        if WebHttpResponseMessage.Content().ReadAs(ResponseInStream) then;

        WebServiceLog.Init();
        WebServiceLog.RequestUrl := copystr(WebHttpRequestMessage.GetRequestUri(), 1, MaxStrLen(WebServiceLog.RequestUrl));
        WebServiceLog.RequestMethod := copystr(WebHttpRequestMessage.Method(), 1, MaxStrLen(WebServiceLog.RequestMethod));

        WebServiceLog.RequestBody.CreateOutStream(ResponseOutStream, TextEncoding::UTF8);
        CopyStream(ResponseOutStream, RestInStream);

        WebServiceLog.RequestBodySize := WebServiceLog.RequestBody.Length();
        WebServiceLog.ContentType := copystr(CurrentContentType, 1, MaxStrLen(WebServiceLog.ContentType));
        WebServiceLog.RequestHeaders := copystr(RestHeaders.ToText(), 1, MaxStrLen(WebServiceLog.RequestHeaders));
        WebServiceLog.ResponseHttpStatusCode := GetHttpStatusCode();
        WebServiceLog.ResponseReasonPhrase := CopyStr(GetResponseReasonPhrase(), 1, MaxStrLen(WebServiceLog.ResponseReasonPhrase));

        WebServiceLog.Response.CreateOutStream(ResponseOutStream, TextEncoding::UTF8);
        CopyStream(ResponseOutStream, ResponseInStream);
        WebServiceLog.ResponseSize := WebServiceLog.Response.Length();
        WebServiceLog.DateTimeCreated := StartDateTime;

        WebServiceLog.User := copystr(userid(), 1, MaxStrLen(WebServiceLog.User));

        WebServiceLog."Duration" := TotalDuration;
        WebServiceLog.Insert();

        if DoCommit then
            Commit();
        */
    end;

    procedure CreateEnvelope(var CurrXmlDocument: XmlDocument; var BodyXmlNode: XmlNode; Username: Text; Password: Text);
    var
        CurrXmlDeclaration: XmlDeclaration;
        HeaderXmlNode, UsernameTokenXmlNode, SecurityXmlNode, PasswordXmlNode, EnvelopeXmlNode, TempXmlNode : XmlNode;
    begin
        CurrXmlDeclaration := XmlDeclaration.Create('1.0', 'UTF-8', 'no');
        CurrXmlDocument := XmlDocument.Create();

        CurrXmlDocument.SetDeclaration(CurrXmlDeclaration);
        XMLDOMMgt.AddRootElementWithPrefix(CurrXmlDocument, 'Envelope', 's', SoapNamespaceTxt, EnvelopeXmlNode);
        XMLDOMMgt.AddAttributeWithPrefix(EnvelopeXmlNode, 'u', 'xmlns', '', SecurityUtilityNamespaceTxt);
        XMLDOMMgt.AddElementWithPrefix(EnvelopeXmlNode, 'Header', '', 's', SoapNamespaceTxt, HeaderXmlNode);

        if (Username <> '') or (Password <> '') then begin
            XMLDOMMgt.AddElementWithPrefix(HeaderXmlNode, 'Security', '', 'o', SecurityExtensionNamespaceTxt, SecurityXmlNode);
            XMLDOMMgt.AddAttributeWithPrefix(SecurityXmlNode, 'mustUnderstand', 's', SoapNamespaceTxt, '1');

            XMLDOMMgt.AddElementWithPrefix(SecurityXmlNode, 'UsernameToken', '', 'o', SecurityExtensionNamespaceTxt, UsernameTokenXmlNode);
            XMLDOMMgt.AddAttributeWithPrefix(UsernameTokenXmlNode, 'Id', 'u', SecurityUtilityNamespaceTxt, CreateUUID());

            XMLDOMMgt.AddElementWithPrefix(UsernameTokenXmlNode, 'Username', Username, 'o', SecurityExtensionNamespaceTxt, TempXmlNode);
            XMLDOMMgt.AddElementWithPrefix(UsernameTokenXmlNode, 'Password', Password, 'o', SecurityExtensionNamespaceTxt, PasswordXmlNode);
            XMLDOMMgt.AddAttribute(PasswordXmlNode, 'Type', UsernameTokenNamespaceTxt);
        end;

        XMLDOMMgt.AddElementWithPrefix(EnvelopeXmlNode, 'Body', '', 's', SoapNamespaceTxt, BodyXmlNode);
        XMLDOMMgt.AddAttributeWithPrefix(BodyXmlNode, 'xsi', 'xmlns', '', SchemaInstanceNamespaceTxt);
        XMLDOMMgt.AddAttributeWithPrefix(BodyXmlNode, 'xsd', 'xmlns', '', SchemaNamespaceTxt);
    end;

    local procedure CreateUUID(): Text
    begin
        exit('uuid-' + DelChr(LowerCase(Format(CreateGuid())), '=', '{}'));
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeSend(WebHttpRequestMessage: HttpRequestMessage; WebHttpResponseMessage: HttpResponseMessage)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterSend(WebHttpRequestMessage: HttpRequestMessage; WebHttpResponseMessage: HttpResponseMessage)
    begin
    end;
}