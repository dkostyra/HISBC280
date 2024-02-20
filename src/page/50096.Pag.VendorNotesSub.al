#pragma implicitwith disable
page 50096 "HISVendor Notes Sub"
{
    ApplicationArea = All;
    Caption = 'HISVendor Notes Sub';
    PageType = ListPart;
    SourceTable = "Record Link";
    SourceTableTemporary = true;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(BlobText; BlobText) { }
                field(Created; Rec.Created) { }
                field("User ID"; Rec."User ID") { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        BlobText := GetRecordLinkNote(Rec);
    end;

    trigger OnOpenPage()
    begin
        //SetVendor('30000');
    end;

    var
        Vendor: Record Vendor;
        VendorRecID: RecordId;
        BlobText: Text[250];

    internal procedure SetVendor(VendorNo: Code[20])
    begin
        if Vendor.Get(VendorNo) then
            VendorRecID := Vendor.RecordId
        else
            Clear(VendorRecID);
        Rec.DeleteAll();
        GetNote();
        CurrPage.Update(false);
    end;

    local procedure GetNote()
    var
        RecordLink: Record "Record Link";
    begin
        RecordLink.SetRange("Record ID", VendorRecID);
        RecordLink.SetRange(Type, RecordLink.Type::Note);
        if RecordLink.FindSet() then
            repeat
                Rec.Init();
                if RecordLink.Note.HasValue then
                    RecordLink.CalcFields(Note);
                Rec.TransferFields(RecordLink);
                Rec.Insert();
            until RecordLink.Next() = 0;
    end;

    local procedure GetRecordLinkNote(recordLinkPar: Record "Record Link"): Text
    var
        //encodingLoc: codeunit Encoding;  //DotNet Encoding;
        binaryReaderLoc: Codeunit DotNet_BinaryReader;//BinaryReader;
        DotEncode: Codeunit DotNet_Encoding;
        DotInS: Codeunit DotNet_Stream;
        inStreamLoc: InStream;
    begin
        // returns the message of a given "Record Link" (notification in RoleCenter)

        if recordLinkPar.Note.HasValue then begin
            recordLinkPar.CalcFields(Note);
            recordLinkPar.Note.CreateInStream(inStreamLoc);
            //encodingLoc.Run(Convert();//encodingLoc.UTF8;
            DotInS.FromInStream(inStreamLoc);
            DotEncode.UTF8();
            binaryReaderLoc.BinaryReaderWithEncoding(DotInS, DotEncode);
            //binaryReaderLoc := binaryReaderLoc.BinaryReader(inStreamLoc, encodingLoc);
            exit(CopyStr(binaryReaderLoc.ReadString(), 1, 250));
        end;
    end;
}

#pragma implicitwith restore
