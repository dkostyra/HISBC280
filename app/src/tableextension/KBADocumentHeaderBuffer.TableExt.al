tableextension 50222 HISKBADocumentHeaderBuffer extends KVSKBADocumentHeaderBuffer
{
    // Hide field by function to be able to use it in docs without trouble
    internal procedure HISGetHomePage(): Text[100]
    begin
#pragma warning disable AL0432
        exit(CopyStr(Rec."Company Home Page", 1, 100));
#pragma warning restore AL0432
    end;
}