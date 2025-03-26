reportextension 50002 HISCreateTransferDocFromPSP extends KVSPSACreateTransferDocFromPSP
{


    dataset
    {
        modify("KVSPSA Job Budget Line")
        {
            trigger OnAfterPostDataItem()
            begin
                SingleInstanceMgt.SetTransferHeaderExists(false);
            end;
        }
    }

    var
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
}