#pragma implicitwith disable
page 50096 "HISVendor Notes Sub"
{
    PageType = ListPart;
    SourceTable = "Record Link";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(BlobText; BlobText) { }
                field(Created; Rec.Created) { }
                field("User ID"; Rec."User ID") { }
            }
        }
    }

    actions
    {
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
        BlobText: Text[250];
        Vendor: Record Vendor;
        VendorRecID: RecordID;
        ViewOption: Option All,Vendor,Document,"Record";

    internal procedure SetVendor(VendorNo: Code[20])
    begin
        if Vendor.Get(VendorNo) then
            VendorRecID := Vendor.RecordId
        else
            Clear(VendorRecID);
        Rec.DeleteAll;
        GetNote;
        CurrPage.Update(false);
    end;

    local procedure GetNote()
    var
        RecordLink: Record "Record Link";
        MyInStream: InStream;
        MyText: Text[250];
    begin
        RecordLink.SetRange("Record ID", VendorRecID);
        RecordLink.SetRange(Type, RecordLink.Type::Note);
        if RecordLink.FindSet then begin
            repeat
                Rec.Init;
                if RecordLink.Note.HasValue then
                    RecordLink.CalcFields(Note);
                Rec.TransferFields(RecordLink);
                Rec.Insert;
            until RecordLink.Next = 0;
        end;
    end;

    local procedure GetRecordLinkNote(recordLinkPar: Record "Record Link"): Text
    var
        recordLinkLoc: Record "Record Link";
        inStreamLoc: InStream;
        //encodingLoc: codeunit Encoding;  //DotNet Encoding;
        binaryReaderLoc: codeunit DotNet_BinaryReader;//BinaryReader;
        DotInS: Codeunit DotNet_Stream;
        DotEncode: Codeunit DotNet_Encoding;
    begin
        // returns the message of a given "Record Link" (notification in RoleCenter)

        if recordLinkPar.Note.HasValue then begin
            recordLinkPar.CalcFields(Note);
            recordLinkPar.Note.CreateInStream(inStreamLoc);
            //encodingLoc.Run(Convert();//encodingLoc.UTF8;
            DotIns.FromInStream(inStreamLoc);
            DotEncode.UTF8();
            binaryReaderLoc.BinaryReaderWithEncoding(DotIns, DotEncode);
            //binaryReaderLoc := binaryReaderLoc.BinaryReader(inStreamLoc, encodingLoc);
            exit(CopyStr(binaryReaderLoc.ReadString, 1, 250));
        end;
    end;
}

#pragma implicitwith restore

