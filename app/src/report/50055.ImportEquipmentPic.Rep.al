/*
// TODO DaKo : Equipment Picture Import
report 50055 "HISImport EquipmentPic"
{
    // HIS

    ProcessingOnly = true;

    dataset
    {
        dataitem(Equipment; Equipment)
        {
            trigger OnAfterGetRecord()
            var
                MyFile: File;
                stream_in: InStream;
                stream_out: OutStream;
                MyPath: Text[250];
                ServerFileName: Text[250];
            begin
                //G:\Einkauf\Lager\Bilder\Werkzeuge\Würth Akkuschrauber BS 18-A.jpg  //66
                //C:\Users\HIADK\Pictures\Austattungsbilder\Bilder

                if Equipment."Path to Picture" <> '' then begin
                    f.Update(2, Equipment.ID);
                    if FileMgt.ClientFileExists(Equipment."Path to Picture") then begin
                        ServerFileName := FileMgt.UploadFileSilent(Equipment."Path to Picture");
                        if MyFile.Open(ServerFileName) then begin
                            MyFile.CreateInStream(stream_in);
                            Equipment.Picture.CreateOutStream(stream_out);
                            CopyStream(stream_out, stream_in);
                            Equipment.Modify;
                            i += 1;
                            f.Update(1, i);
                        end;
                        FileMgt.DeleteServerFile(ServerFileName);
                    end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                f.Close;
                Message(SuccessMsg, i);
            end;

            trigger OnPreDataItem()
            begin
                f.Open(UpdateProgressPictureTxt);
            end;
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

    labels
    {
    }

    trigger OnInitReport()
    begin
        if not Confirm(UpdatePicturesQst, true) then
            CurrReport.Quit;
    end;

    var
        FileMgt: Codeunit "File Management";
        f: Dialog;
        i: Integer;
        UpdatePicturesQst: Label 'Update Pictures?';
        UpdateProgressPictureTxt: Label 'Pictures are updating ######1# #########2#';
        SuccessMsg: Label '%1 Pictures have been imported.';
}
*/
