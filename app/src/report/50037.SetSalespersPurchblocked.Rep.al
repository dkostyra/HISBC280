report 50037 "Set Salespers./Purch. blocked"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1222         Created For KT 1217 by HIS

    Caption = 'Set Salespers./Purch. blocked';
    ProcessingOnly = true;
    UseRequestPage = false;
    UsageCategory = None;

    dataset
    {
        dataitem("Employee/T"; EmployeeTVX)
        {
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = field("No.");
                dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
                {
                    DataItemLink = Code = field("Salespers./Purch. Code");

                    trigger OnAfterGetRecord()
                    begin
                        if "Employee/T"."Leaving Date" <= Today then
                            if Blocked then begin
                                Blocked := true;
                                Modify(true);
                                InsertNote("Salesperson/Purchaser");
                            end;
                    end;
                }
            }

            trigger OnPreDataItem()
            begin
                SetFilter("Leaving Date", '<>%1&<=%2', 0D, Today);
            end;
        }
    }

    labels { }

    var
        BlockedForLeavingDateTxt: Label 'Blocked because leaving date reached.';

    local procedure InsertNote(pSalespers: Record "Salesperson/Purchaser")
    var
        RecordLink: Record "Record Link";
        RecRef: RecordRef;
        OStr: OutStream;
    begin
        RecRef.GetTable(pSalespers);
        RecordLink.Init();
        RecordLink."Link ID" := 0;
        RecordLink."Record ID" := RecRef.RecordId;
#pragma warning disable AA0139
        RecordLink.URL1 := GetUrl(ClientType::Current, CompanyName, ObjectType::Page, Page::"Salesperson/Purchaser Card");
#pragma warning restore AA0139
        RecordLink.Type := RecordLink.Type::Note;
        RecordLink.Created := CurrentDateTime;
#pragma warning disable AA0139
        RecordLink."User ID" := UserId;
        RecordLink.Company := CompanyName;
#pragma warning restore AA0139
        RecordLink.Notify := true;
        RecordLink.Note.CreateOutStream(OStr);
        //SetText(BlockedForLeavingDateTxt, RecordLink);
        OStr.WriteText(BlockedForLeavingDateTxt);
        RecordLink.Insert();
    end;

    // local procedure SetText(NoteText: Text; var RecordLink: Record "Record Link")
    // var
    //     OStr: OutStream;
    //     s: Text;
    //     lf: Text;
    //     c1: Char;
    //     c2: Char;
    //     x: Integer;
    //     y: Integer;
    //     i: Integer;
    //     // SystemUTF8Encoder: DotNet UTF8Encoding;
    //     // SystemByteArray: DotNet Array;
    //      SystemUTF8Encoder: Codeunit Encoding;
    //      SystemByteArray: Codeunit DotNet_Array;

    // begin

    //     s := NoteText;
    //     //SystemUTF8Encoder := SystemUTF8Encoder.UTF8Encoding;
    //     //SystemByteArray := SystemUTF8Encoder.GetBytes(s);
    //     SystemUTF8Encoder.Convert(8,16,s);
    //     SystemByteArray.StringArray();;
    //     RecordLink.Note.CreateOutStream(OStr);
    //     x := SystemByteArray.Length div 128;
    //     if x > 1 then
    //         y := SystemByteArray.Length - 128 * (x - 1)
    //     else
    //         y := SystemByteArray.Length;
    //     c1 := y;
    //     OStr.Write(c1);
    //     if x > 0 then begin
    //         c2 := x;
    //         OStr.Write(c2);
    //     end;
    //     for i := 0 to SystemByteArray.Length - 1 do begin
    //         c1 := SystemByteArray.GetValue(i);
    //         OStr.Write(c1);
    //     end;
    // end;
}
