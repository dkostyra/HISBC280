codeunit 50003 HISUserManagement
{
    internal procedure GetUserByID(UserGuid: Guid): Text[80]
    var
        User: Record User;
    begin
        if not User.Get(UserGuid) then
            exit('');
        exit(User."Full Name");
    end;

    internal procedure GetJobRespCenter(DocTypePar: enum DocumentTypesResponsible; JobAccRespCenterPar: Code[10]; CustVendRespCenterPar: Code[10]): Code[10]
    var
        AccTypeLoc: Text[50];
        JobLoc: Record Job;
        RespCenter: Record "Responsibility Center";
        UserRespCenter: Code[10];
        UserSetupMgt: Codeunit "User Setup Management";
        Text000: label 'customer';
        Text001: label 'vendor';
        Text003: label 'This document will be processed in your %2.';
        C_PSA001: Label '%1 is related to %2 %3 and/or %5 is related to %2 %6. Your identification is setup to process from %2 %4.';
    begin
        CASE DocTypePar OF
            DocTypePar::Sales:
                BEGIN
                    AccTypeLoc := Text000;
                    UserRespCenter := UserSetupMgt.GetSalesFilter;
                END;
            DocTypePar::Purchase:
                BEGIN
                    AccTypeLoc := Text001;
                    UserRespCenter := UserSetupMgt.GetPurchasesFilter;
                END;
            DocTypePar::Service:
                BEGIN
                    AccTypeLoc := Text000;
                    UserRespCenter := UserSetupMgt.GetServiceFilter;
                END;
        END;

        IF (UserRespCenter <> '') AND
           (((JobAccRespCenterPar <> '') AND
             (JobAccRespCenterPar <> UserRespCenter)) OR
            ((CustVendRespCenterPar <> '') AND
             (CustVendRespCenterPar <> UserRespCenter)))
        THEN
            MESSAGE(
              C_PSA001 +
              Text003,
              AccTypeLoc, RespCenter.TABLECAPTION, CustVendRespCenterPar, UserRespCenter, JobLoc.TABLECAPTION, JobAccRespCenterPar);
        CASE TRUE OF
            (UserRespCenter = '') AND (JobAccRespCenterPar = '') AND (CustVendRespCenterPar <> ''):
                EXIT(CustVendRespCenterPar);
            (UserRespCenter = '') AND (JobAccRespCenterPar <> ''):
                EXIT(JobAccRespCenterPar);
            ELSE
                EXIT(UserRespCenter);
        END;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", 'OnAfterLogin', '', false, false)]
    local procedure ChooseResponsibilityCenter()
    var
        HISMgt: Codeunit "HIS Management";
    begin
        HISMgt.SetResponsibilityCenter();
    end;

}