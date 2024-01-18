page 5408955 "HISECMBridge FileList"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-02-18  kha               created

    Caption = 'Files';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "ECMBridge Document";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            usercontrol(Dropzone; "EcmBridge4Nav.AddInJS.Dropzone")
            {

                trigger ControlAddInReady()
                begin
                end;

                trigger FileDropped(fileName: Text; fileUrl: Text)
                begin
                    AddFile(fileName);
                    AddUrl(fileName + ';' + fileUrl);
                    if FindLast then;
                    if FindFirst then;
                    CurrPage.Update(false);
                end;
            }
            repeater(Group)
            {
                field(Value; Value)
                {
                    Caption = 'Filename';
                }
            }
        }
    }

    actions
    {
    }

    var
        FilesArray: array[100] of Text;

    [Scope('Internal')]
    procedure AddFile(FilenamePar: Text[255])
    begin
        Init;
        UID := CreateGuid;
        Name := UID;
        Value := FilenamePar;
        Insert;
    end;

    local procedure AddUrl(Url: Text)
    var
        i: Integer;
        StillSearching: Boolean;
    begin
        i := 1;
        StillSearching := true;
        while (i <= 100) and (StillSearching) do begin
            if FilesArray[i] = '' then begin
                FilesArray[i] := Url;
                StillSearching := false;
            end;
            i += 1;
        end;
    end;

    local procedure GetFileName(Url: Text): Text
    var
        PosLoc: Integer;
    begin
        PosLoc := StrPos(Url, ';');
        exit(CopyStr(Url, 1, PosLoc - 1));
    end;

    [Scope('Internal')]
    procedure GetFileUrl(IndexPar: Integer): Text
    begin
        if (IndexPar < 1) or (IndexPar > 100) then
            exit('');
        exit(FilesArray[IndexPar]);
    end;
}

