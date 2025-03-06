/*
codeunit 50124 SendToWebservice
{
    trigger OnRun()
    begin
      SendFileToWebService('C:\Users\hiadk\Documents\MainDocument.xml','https://hgsv0410.ad-hac.eu:7547/BCTest_WS/WS/H%C3%B6rmann%20Warnsysteme/Codeunit/Import_GL_Data');
    end;
        
    
   internal procedure SendFileToWebService(filePath: Text[250]; webServiceUrl: Text[250])
var
    HttpClient: HttpClient;
    HttpRequestMessage: HttpRequestMessage;
    HttpResponseMessage: HttpResponseMessage;
    Content: HttpContent;
    InStream: InStream;
    TempBlob: Codeunit "Temp Blob";
    FileManagement: Codeunit "File Management";
begin
    // Öffne die Datei als InStream
    //if not FileManagement.BLOBImportFromFile(InStream, filePath) then
     FileManagement.BLOBImport(TempBlob,filePath);
        //error('Could not open file.');

    // Erstelle eine neue HTTP-Anfrage
    HttpRequestMessage := HttpRequestMessage.
    //.HttpRequestMessage('POST', webServiceUrl);

    // Setze den Content-Type Header
    HttpRequestMessage.GetHeaders().Add('Content-Type', 'application/octet-stream');

    // Stelle den Inhalt als InStream bereit
    Content.WriteFrom(InStream);
    HttpRequestMessage.SetContent(Content);

    // Sende die Anfrage
    HttpClient.Send(HttpRequestMessage, HttpResponseMessage);

    // Überprüfe die Antwort
    if not HttpResponseMessage.IsSuccessStatusCode() then
        error('Failed to send file. Status Code: %1', HttpResponseMessage.HttpStatusCode());
end;
    
    
}
*/