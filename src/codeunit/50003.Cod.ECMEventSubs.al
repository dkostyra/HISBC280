codeunit 59998 "HISECM EventSubs"
{
    /* TODO ECM
    // ---------------------------------------------------------------
    // KUMAvision AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS035  2021-06-04  MFE     1509         Subscriber OnAfterPostSalesDocAssignCertificateOfAchievement


    trigger OnRun()
    begin
    end;

    local procedure AssignCertificateOfAchievement(var SalesHeader: Record "Sales Header"; SalesInvHdrNo: Code[20])
    var
        ECMBridgeLoc: Codeunit "ECMBridge Serverside";
        queryLoc: DotNet Query;
        SalesInvHdrLoc: Record "Sales Invoice Header";
        FieldmappingQueryCOALoc: Integer;
        ECMBridgeSetupLoc: Record "ECMBridge Setup";
        parameterLoc: Text;
    begin
        //start KVS001.mfe
        ECMBridgeSetupLoc.Get;

        SalesInvHdrLoc.Reset;
        if SalesInvHdrLoc.Get(SalesInvHdrNo) then begin
            if SalesInvHdrLoc.FindFirst then begin
                SalesInvHdrLoc.SetRange("No.", SalesInvHdrNo);
                if SalesInvHdrLoc.FindFirst then begin
                    // Use Query-Fieldmapping
                    parameterLoc := ECMBridgeLoc.PerformMapping(1, SalesInvHdrLoc.TableName, SalesInvHdrLoc.GetPosition(false), ECMBridgeSetupLoc.FieldMapInvLedgerEntriesQry);
                    // MESSAGE(parameterLoc);
                    ECMBridgeLoc.InitECMBridge;
                    queryLoc := queryLoc.Query(ECMBridgeLoc.GetClientSession);
                    queryLoc.SetFieldValues(parameterLoc);
                    if queryLoc.Search > 0 then begin
                        repeat
                            // reindex with indexfieldmapping
                            parameterLoc := ECMBridgeLoc.PerformMapping(0, SalesInvHdrLoc.TableName, SalesInvHdrLoc.GetPosition(false), ECMBridgeSetupLoc.FieldMapInvLedgerEntries);
                            queryLoc.SetIndexValues(parameterLoc);
                            queryLoc.Update;
                        until not queryLoc.Next;
                    end;
                end;
            end;
        end;
        //stop KVS001.mfe
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', false, true)]
    internal procedure OnAfterPostSalesDocAssignCertificateOfAchievement(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20])
    begin
        //start KVS001.mfe
        AssignCertificateOfAchievement(SalesHeader, SalesInvHdrNo);
        //stop KVS001.mfe
    end;
    */
}

