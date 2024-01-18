codeunit 50027 "HISGuarantee Register Step1"
{
    // ---------------------------------------------------------------
    // KUMAvision AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000         2022-02-21  TEN     1622         Object created

    TableNo = "CDC Document";

    trigger OnRun()
    begin
        Document.Copy(Rec);
        ArchiveDocument;
        Rec := Document;
    end;

    var
        Document: Record "CDC Document";

    [Scope('Internal')]
    procedure ArchiveDocument()
    var
        ecmBridgeLoc: Codeunit ECMBridge;
        returnParamLoc: Text;
        [RunOnClient]
        archiveLoc: DotNet IndexArchiving;
        fieldmappingHeaderLoc: Record "Fieldmapping Header";
        C_NoPurchDocFoundErrLoc: Label 'Neither a posted nor an unposted Purchase Document with the No. %2 could be found for the DC-Document %1.';
        EMailFileNameLoc: Text;
        DCSetup: Record "CDC Document Capture Setup";
        GuaranteeStatement: Record "Guarantee Statement";
        FieldMappingID: Integer;
        Template: Record "CDC Template";
    begin
        if Document."Created Doc. Table No." <> DATABASE::"Guarantee Statement" then
            exit;

        DCSetup.Get;
        Template.Get(Document."Template No.");
        if Template."Source Record Table ID" = DATABASE::Vendor then begin
            DCSetup.TestField("Fieldmapping Guar. Vend.");
            FieldMappingID := DCSetup."Fieldmapping Guar. Vend.";
        end else begin
            DCSetup.TestField("Fieldmapping Guar. Cust.");
            FieldMappingID := DCSetup."Fieldmapping Guar. Cust.";
        end;
        GuaranteeStatement.Get(Document."Created Doc. No.");
        //Archive Document
        if ecmBridgeLoc.ArchivingActive then begin
            if ecmBridgeLoc.InitECMBridge <> '' then begin
                returnParamLoc := ecmBridgeLoc.PerformMapping(0, GuaranteeStatement.TableName, GuaranteeStatement.GetPosition(false), FieldMappingID);
                archiveLoc := archiveLoc.IndexArchiving(ecmBridgeLoc.GetClientSession);
                if archiveLoc.IsConnected then begin
                    archiveLoc.SetFieldValues(returnParamLoc);
                    archiveLoc.AddFile(Document.GetPdfFileName);
                    // Archive E-Mail to same DMS-File as the related pdf
                    if Document.HasEmailFile then begin
                        EMailFileNameLoc := Document.GetEMailFileName;
                        if EMailFileNameLoc <> '' then begin
                            archiveLoc.AddFile(EMailFileNameLoc);
                        end;
                    end;
                    archiveLoc.Save;
                end;
            end;
        end;
    end;
}

