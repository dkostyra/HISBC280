/// <summary>
/// HISX2APIClient  (Codeunit 50191)
///
/// Thin HTTP wrapper for the X2API transport layer.
/// All credential handling goes through Isolated Storage – tokens are never
/// stored in a table or passed as plain text across AL object boundaries
/// more than necessary.
///
/// Only this codeunit talks to external systems.
/// </summary>
codeunit 50191 HISX2APIClient
{
    // -----------------------------------------------------------------------
    // Public – HTTP verbs
    // -----------------------------------------------------------------------

    /// <summary>
    /// HTTP GET – fetches JSON from pUrl.
    /// pConnectionCode is used to load the secret from Isolated Storage.
    /// </summary>
    procedure SendGet(
        pUrl: Text;
        pConnectionCode: Code[20];
        var pResponseJson: JsonToken): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        ResponseText: Text;
        ErrorMsg: Text;
    begin
        PrepareRequest(Request, 'GET', pUrl, '', pConnectionCode);

        if not Client.Send(Request, Response) then begin
            ErrorMsg := GetLastErrorText();
            LogHttpError(pConnectionCode, 'GET', pUrl, ErrorMsg);
            Error(HttpSendErr, 'GET', pUrl, ErrorMsg);
        end;

        if not Response.IsSuccessStatusCode then begin
            Response.Content.ReadAs(ResponseText);
            ErrorMsg := StrSubstNo(HttpStatusErr, Response.HttpStatusCode, ResponseText);
            LogHttpError(pConnectionCode, 'GET', pUrl, ErrorMsg);
            Error(ErrorMsg);
        end;

        Response.Content.ReadAs(ResponseText);
        exit(ParseJsonResponse(ResponseText, pResponseJson));
    end;

    /// <summary>
    /// HTTP POST – sends pJsonBody to pUrl and returns the parsed response.
    /// </summary>
    procedure SendPost(
        pUrl: Text;
        pJsonBody: Text;
        pConnectionCode: Code[20];
        var pResponseJson: JsonToken): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        ResponseText: Text;
        ErrorMsg: Text;
    begin
        PrepareRequest(Request, 'POST', pUrl, pJsonBody, pConnectionCode);

        if not Client.Send(Request, Response) then begin
            ErrorMsg := GetLastErrorText();
            LogHttpError(pConnectionCode, 'POST', pUrl, ErrorMsg);
            Error(HttpSendErr, 'POST', pUrl, ErrorMsg);
        end;

        if not Response.IsSuccessStatusCode then begin
            Response.Content.ReadAs(ResponseText);
            ErrorMsg := StrSubstNo(HttpStatusErr, Response.HttpStatusCode, ResponseText);
            LogHttpError(pConnectionCode, 'POST', pUrl, ErrorMsg);
            Error(ErrorMsg);
        end;

        Response.Content.ReadAs(ResponseText);
        exit(ParseJsonResponse(ResponseText, pResponseJson));
    end;

    /// <summary>
    /// HTTP PATCH – updates a resource at pUrl with pJsonBody.
    /// </summary>
    procedure SendPatch(
        pUrl: Text;
        pJsonBody: Text;
        pConnectionCode: Code[20];
        var pResponseJson: JsonToken): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        ResponseText: Text;
        ErrorMsg: Text;
    begin
        PrepareRequest(Request, 'PATCH', pUrl, pJsonBody, pConnectionCode);

        if not Client.Send(Request, Response) then begin
            ErrorMsg := GetLastErrorText();
            LogHttpError(pConnectionCode, 'PATCH', pUrl, ErrorMsg);
            Error(HttpSendErr, 'PATCH', pUrl, ErrorMsg);
        end;

        if not Response.IsSuccessStatusCode then begin
            Response.Content.ReadAs(ResponseText);
            ErrorMsg := StrSubstNo(HttpStatusErr, Response.HttpStatusCode, ResponseText);
            LogHttpError(pConnectionCode, 'PATCH', pUrl, ErrorMsg);
            Error(ErrorMsg);
        end;

        Response.Content.ReadAs(ResponseText);
        exit(ParseJsonResponse(ResponseText, pResponseJson));
    end;

    // -----------------------------------------------------------------------
    // Public – Secret management (Isolated Storage)
    // -----------------------------------------------------------------------

    /// <summary>
    /// Stores a secret (token / password) in Isolated Storage.
    /// Call this from the connection setup page when the user enters credentials.
    /// The secret is keyed by SecretName so multiple connections can coexist.
    /// </summary>
    procedure StoreSecret(pSecretName: Text[100]; pSecretValue: Text)
    begin
        if pSecretName = '' then
            exit;
        if IsolatedStorage.Contains(pSecretName, DataScope::Company) then
            IsolatedStorage.Delete(pSecretName, DataScope::Company);
        IsolatedStorage.Set(pSecretName, pSecretValue, DataScope::Company);
    end;

    /// <summary>
    /// Returns true if a secret for pSecretName exists in Isolated Storage.
    /// </summary>
    procedure HasSecret(pSecretName: Text[100]): Boolean
    begin
        if pSecretName = '' then
            exit(false);
        exit(IsolatedStorage.Contains(pSecretName, DataScope::Company));
    end;

    /// <summary>
    /// Deletes a stored secret. Call on connection deletion.
    /// </summary>
    procedure DeleteSecret(pSecretName: Text[100])
    begin
        if pSecretName = '' then
            exit;
        if IsolatedStorage.Contains(pSecretName, DataScope::Company) then
            IsolatedStorage.Delete(pSecretName, DataScope::Company);
    end;

    // -----------------------------------------------------------------------
    // Private
    // -----------------------------------------------------------------------

    local procedure PrepareRequest(
        var pRequest: HttpRequestMessage;
        pMethod: Text;
        pUrl: Text;
        pJsonBody: Text;
        pConnectionCode: Code[20])
    var
        Connection: Record "HISX2API Connection";
        Headers: HttpHeaders;
        Content: HttpContent;
        SecretValue: Text;
        ContentHeaders: HttpHeaders;
    begin
        pRequest.Method := pMethod;
        pRequest.SetRequestUri(pUrl);

        pRequest.GetHeaders(Headers);
        Headers.Add('Accept', 'application/json');

        if Connection.Get(pConnectionCode) then
            case Connection."Auth Type" of
                Connection."Auth Type"::"Bearer Token":
                    begin
                        if Connection."Secret Name" <> '' then
                            if IsolatedStorage.Get(Connection."Secret Name", DataScope::Company, SecretValue) then
                                Headers.Add('Authorization', 'Bearer ' + SecretValue);
                    end;
                Connection."Auth Type"::"Basic Auth":
                    begin
                        if Connection."Secret Name" <> '' then
                            if IsolatedStorage.Get(Connection."Secret Name", DataScope::Company, SecretValue) then
                                // SecretValue expected as "user:password" – caller must store it that way
                                Headers.Add('Authorization', 'Basic ' + Base64Encode(SecretValue));
                    end;
            end;

        if pJsonBody <> '' then begin
            Content.WriteFrom(pJsonBody);
            Content.GetHeaders(ContentHeaders);
            if ContentHeaders.Contains('Content-Type') then
                ContentHeaders.Remove('Content-Type');
            ContentHeaders.Add('Content-Type', 'application/json');
            pRequest.Content := Content;
        end;
    end;

    local procedure ParseJsonResponse(pResponseText: Text; var pResult: JsonToken): Boolean
    begin
        if pResponseText = '' then
            exit(false);
        exit(pResult.ReadFrom(pResponseText));
    end;

    local procedure Base64Encode(pInput: Text): Text
    var
        Base64Convert: Codeunit "Base64 Convert";
    begin
        exit(Base64Convert.ToBase64(pInput));
    end;

    local procedure LogHttpError(pConnectionCode: Code[20]; pMethod: Text; pUrl: Text; pError: Text)
    var
        LogEntry: Record "HISX2API Log";
    begin
        // Best-effort logging – do not error if log insert fails
        LogEntry.Init();
        LogEntry."Connection Code" := pConnectionCode;
        LogEntry."HISTimestamp" := CurrentDateTime;
        LogEntry.Status := LogEntry.Status::Error;
        LogEntry."Error Message" :=
            CopyStr(StrSubstNo('%1 %2 → %3', pMethod, pUrl, pError), 1, 2048);
        LogEntry."Triggered By" := CopyStr(UserId, 1, 50);
        if LogEntry.Insert() then;
    end;

    var
        HttpSendErr: Label 'HTTP %1 to %2 failed: %3';
        HttpStatusErr: Label 'HTTP request returned status %1: %2';
}
