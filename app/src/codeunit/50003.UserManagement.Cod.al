codeunit 50003 HISUserManagement
{
    internal procedure GetJobRespCenter(DocTypePar: Enum DocumentTypesResponsible; JobAccRespCenterPar: Code[10]; CustVendRespCenterPar: Code[10]): Code[10]
    var
        JobLoc: Record Job;
        RespCenter: Record "Responsibility Center";
        UserSetupMgt: Codeunit "User Setup Management";
        UserRespCenter: Code[10];
        CustTxt: Label 'customer';
        ProcessingTxt: Label 'This document will be processed in your %2.';
        PSA001Txt: Label '%1 is related to %2 %3 and/or %5 is related to %2 %6. Your identification is setup to process from %2 %4.';
        VendTxt: Label 'vendor';
        AccTypeLoc: Text[50];
    begin
        case DocTypePar of
            DocTypePar::Sales:
                begin
                    AccTypeLoc := CustTxt;
                    UserRespCenter := UserSetupMgt.GetSalesFilter();
                end;
            DocTypePar::Purchase:
                begin
                    AccTypeLoc := VendTxt;
                    UserRespCenter := UserSetupMgt.GetPurchasesFilter();
                end;
            DocTypePar::Service:
                begin
                    AccTypeLoc := CustTxt;
                    UserRespCenter := UserSetupMgt.GetServiceFilter();
                end;
        end;

        if (UserRespCenter <> '') and
           (((JobAccRespCenterPar <> '') and
             (JobAccRespCenterPar <> UserRespCenter)) or
            ((CustVendRespCenterPar <> '') and
             (CustVendRespCenterPar <> UserRespCenter)))
        then
            Message(
              PSA001Txt +
              ProcessingTxt,
              AccTypeLoc, RespCenter.TableCaption, CustVendRespCenterPar, UserRespCenter, JobLoc.TableCaption, JobAccRespCenterPar);
        case true of
            (UserRespCenter = '') and (JobAccRespCenterPar = '') and (CustVendRespCenterPar <> ''):
                exit(CustVendRespCenterPar);
            (UserRespCenter = '') and (JobAccRespCenterPar <> ''):
                exit(JobAccRespCenterPar);
            else
                exit(UserRespCenter);
        end;
    end;

    internal procedure GetUserByID(UserGuid: Guid): Text[80]
    var
        User: Record User;
    begin
        if not User.Get(UserGuid) then
            exit('');
        exit(User."Full Name");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", OnAfterLogin, '', false, false)]
    local procedure ChooseResponsibilityCenter()
    var
        HISManagement: Codeunit HISManagement;
    begin
        HISManagement.SetResponsibilityCenter();
    end;
}