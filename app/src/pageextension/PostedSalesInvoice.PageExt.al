// ToDo : ECM File Plan integration, HitListByPart
pageextension 50049 "HISPosted Sales Invoice" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Payment Method Code")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {
        addafter(ActivityLog)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    NewAuditMgt: Codeunit "HISNew Audit Management";
                begin
                    NewAuditMgt.CreateAudit(Enum::HISAuditTypes::Customer, Rec."Sell-to Customer No.", Enum::HISAuditDocumentTypes::"Posted Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }

            action(HISEMailWithAttachment)
            {
                ApplicationArea = All;
                Caption = 'E-Mail with Attachments';
                Ellipsis = true;
                Image = SendAsPDF;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CreateEmailWithAttachments();
                end;
            }
        }
    }

    local procedure CreateEmailWithAttachments()
    var
    // ToDo : ECM E-Mail
    // CompanyInformation: Record "Company Information";
    // [RunOnClient]
    // "Query": DotNet Query;
    // [RunOnClient]
    // Archiving: DotNet IndexArchiving;
    // ECMBridge: Codeunit HISECMBridge;
    // ClientSession: Text;
    // DocumentCount: Integer;
    // Parameters: Text;
    // ErrNoDocs: Label 'no matching documents found';
    // Index: Integer;
    // EMail: Codeunit "ECMBridge Mail";
    // Path: Text;
    // FileManagement: Codeunit "File Management";
    // Filename: Text;
    // Attachments: array[100] of Text;
    begin
        // ClientSession := ECMBridge.InitECMBridge();
        // Query := Query.Query(ClientSession);
        // Parameters := ECMBridge.PerformDefaultMapping(2, TableName, GetPosition(false));
        // Query.SetFieldValues(Parameters);
        // DocumentCount := Query.Search();
        // if DocumentCount <= 0 then
        //     Error(ErrNoDocs);

        // CompanyInformation.Get;

        // Archiving := Archiving.IndexArchiving(ClientSession);
        // Index := 0;
        // //Invoice is first in pdf file
        // repeat
        //     if Query.GetValue('$Category') = 'PSA/Verkauf/Verkaufsrechnungen' then begin
        //         Archiving.AddFileAsByteArray(Format(Index) + '-' + Query.FileName(0), Query.GetFileData(0));
        //         Filename := Query.GetValue('GebuchteNr');
        //         break;
        //     end;
        // until Query.Next() = false;
        // //add all Attachments
        // Query.First();
        // repeat
        //     if Query.GetValue('$Category') = 'PSA/Verkauf/Leistungsnachweise' then begin
        //         Index += 1;
        //         Archiving.AddFileAsByteArray(Format(Index) + '-' + Query.FileName(0), Query.GetFileData(0));
        //     end;
        // until Query.Next() = false;

        // Path := FileManagement.CreateClientTempSubDirectory();
        // Attachments[1] := FileManagement.CombinePath(Path, CompanyInformation.Name + ' - Rechnung ' + Filename + '.pdf');
        // Archiving.JoinFiles(Attachments[1]);

        // EMail.NewMessage('', '', '', '', Attachments, true);

        // FileManagement.DeleteClientFile(Attachments[1]);
        // FileManagement.DeleteClientDirectory(Path);
    end;
}

