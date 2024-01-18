pageextension 50049 HISpageextension50049 extends "Posted Sales Invoice"
{
    // #1..76
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 003 2022-02-23  kha     1615         New Action "EMail with Attachments"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS248  2021-05-04  DAKO   200049949    New Field "Posting Description"
    layout
    {
        addafter("Payment Method Code")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
        }
        addafter(Commission)
        {
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Visible = false;
            }
        }
        addafter(Control1905767507)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
            }
        }
    }
    actions
    {
        addafter("C&ommission Entries")
        {
            action("HISNew Audit")
            {
                Caption = 'New Audit';
                Image = Answers;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                    AuditMgt: Codeunit "Old Audit Management";
                    NewAuditMgt: Codeunit "New Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(2 {Customer},"Sell-to Customer No.",6 {Posted Sales Invoice},"No.",'',"Document Date");
                    NewAuditMgt.CreateAudit(2, "Sell-to Customer No.", 6, "No.", '', "Document Date", "Job No.");
                    // HIS140.DAKO--
                end;
            }
        }
        addafter(ActivityLog)
        {
            action(HISEMailWithAttachment)
            {
                Caption = 'E-Mail with Attachments';
                Ellipsis = true;
                Image = SendAsPDF;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    //Start kvs003.kha
                    CreateEmailWithAttachments();
                    //Stop kvs003.kha
                end;
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";

    var
        _ECMGlobal_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocExchStatusStyle := GetDocExchStatusStyle;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocExchStatusStyle := GetDocExchStatusStyle;

        // START ECM001.stw
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        if QueryActive then
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        if QueryActive then begin
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false),0,CurrPage.ObjectId);
          CurrPage.QueryPart.PAGE.QueryAction();
        end;
        exit(Steps);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: _ECMLoc_)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetSecurityFilterOnRespCenter;
        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;

        #4..12
        SetRange("Advance Document Type","Advance Document Type"::" ");
        FilterGroup(0);
        // stop az01.mz
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..15

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Invoice Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Invoice Header",1);
        // STOP ECM001.stw
        */
        //end;

    local procedure _ECM_()
    begin
    end;

    local procedure CreateEmailWithAttachments()
    var
        CompanyInformation: Record "Company Information";
        [RunOnClient]
        "Query": DotNet Query;
        [RunOnClient]
        Archiving: DotNet IndexArchiving;
        ECMBridge: Codeunit ECMBridge;
        ClientSession: Text;
        DocumentCount: Integer;
        Parameters: Text;
        ErrNoDocs: Label 'no matching documents found';
        Index: Integer;
        EMail: Codeunit "ECMBridge Mail";
        Path: Text;
        FileManagement: Codeunit "File Management";
        Filename: Text;
        Attachments: array[100] of Text;
    begin
        ClientSession := ECMBridge.InitECMBridge();
        Query := Query.Query(ClientSession);
        Parameters := ECMBridge.PerformDefaultMapping(2, TableName, GetPosition(false));
        Query.SetFieldValues(Parameters);
        DocumentCount := Query.Search();
        if DocumentCount <= 0 then
            Error(ErrNoDocs);

        CompanyInformation.Get;

        Archiving := Archiving.IndexArchiving(ClientSession);
        Index := 0;
        //Invoice is first in pdf file
        repeat
            if Query.GetValue('$Category') = 'PSA/Verkauf/Verkaufsrechnungen' then begin
                Archiving.AddFileAsByteArray(Format(Index) + '-' + Query.FileName(0), Query.GetFileData(0));
                Filename := Query.GetValue('GebuchteNr');
                break;
            end;
        until Query.Next() = false;
        //add all Attachments
        Query.First();
        repeat
            if Query.GetValue('$Category') = 'PSA/Verkauf/Leistungsnachweise' then begin
                Index += 1;
                Archiving.AddFileAsByteArray(Format(Index) + '-' + Query.FileName(0), Query.GetFileData(0));
            end;
        until Query.Next() = false;

        Path := FileManagement.CreateClientTempSubDirectory();
        Attachments[1] := FileManagement.CombinePath(Path, CompanyInformation.Name + ' - Rechnung ' + Filename + '.pdf');
        Archiving.JoinFiles(Attachments[1]);

        EMail.NewMessage('', '', '', '', Attachments, true);

        FileManagement.DeleteClientFile(Attachments[1]);
        FileManagement.DeleteClientDirectory(Path);
    end;
}

