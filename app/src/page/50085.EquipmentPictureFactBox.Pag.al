/*
page 50085 "HISEquipment  Picture FactBox"
{
    Caption = 'Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = HISEquipment;

    layout
    {
        area(content)
        {
            field(Picture; Picture)
            {
                ShowCaption = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CameraAvailable := CameraProvider.IsAvailable;
        if CameraAvailable then
            CameraProvider := CameraProvider.Create;
    end;

    var
        CameraAvailable: Boolean;
        [RunOnClient]
        [WithEvents]
        CameraProvider: DotNet CameraProvider;

    trigger CameraProvider::PictureAvailable(PictureName: Text; PictureFilePath: Text)
    var
        File: File;
        Outstream: OutStream;
        Instream: InStream;
    begin
        if (PictureName = '') or (PictureFilePath = '') then
            exit;
        File.Open(PictureFilePath);
        File.CreateInStream(Instream);

        Picture.CreateOutStream(Outstream);
        CopyStream(Outstream, Instream);
        Modify(true);

        File.Close;
        if Erase(PictureFilePath) then;
    end;
}

*/