report 50112 HISAddContactsToMailingGroup
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Add Contacts to Mailing Group';
    ProcessingOnly = true;
    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Starting Date", "KVSPSASalesperson Code", "Sell-to Contact No.";

            trigger OnAfterGetRecord()
            var
                Cont: Record Contact;
                ContPerson: Record Contact;
            begin

                if bCheckSalesCont then
                    if Cont.Get(Job."Sell-to Contact No.") then
                        if Cont.Type = Cont.Type::Person then begin
                            if not IsInList(MailingListCode, Cont."No.") then
                                InsertContact(MailingListCode, Cont."No.");
                        end else begin
                            ContPerson.SetRange("Company No.", Cont."No.");
                            ContPerson.SetRange(Type, ContPerson.Type::Person);
                            if ContPerson.FindSet() then
                                repeat
                                    if not IsInList(MailingListCode, ContPerson."No.") then
                                        InsertContact(MailingListCode, ContPerson."No.");
                                until ContPerson.Next() = 0;
                        end;
                if bCheckPurchCont then begin
                    tDateFilter := Job.GetFilter("Starting Date");
                    PurchInv.SetRange("KVSPSAJob No.", Job."No.");
                    PurchInv.SetFilter("Buy-from Contact No.", '<>%1', '');
                    if tDateFilter <> '' then
                        PurchInv.SetFilter("Posting Date", tDateFilter);
                    if PurchInv.FindSet() then
                        repeat
                            if Cont.Get(PurchInv."Buy-from Contact No.") then
                                if Cont.Type = Cont.Type::Person then begin
                                    if not IsInList(MailingListCode, Cont."No.") then
                                        InsertContact(MailingListCode, Cont."No.");
                                end else begin
                                    ContPerson.SetRange("Company No.", Cont."No.");
                                    ContPerson.SetRange(Type, ContPerson.Type::Person);
                                    if ContPerson.FindSet() then
                                        repeat
                                            if not IsInList(MailingListCode, ContPerson."No.") then
                                                InsertContact(MailingListCode, ContPerson."No.");
                                        until ContPerson.Next() = 0;
                                end;
                        until PurchInv.Next() = 0;
                end;

                if bCheckJobCont then begin
                    JobCont.SetRange("Job No.", Job."No.");
                    if JobCont.FindSet() then
                        repeat
                            if Cont.Get(JobCont."Contact No.") then
                                if Cont.Type = Cont.Type::Person then
                                    if not IsInList(MailingListCode, Cont."No.") then
                                        InsertContact(MailingListCode, Cont."No.");
                        until JobCont.Next() = 0;
                end;
            end;

            trigger OnPostDataItem()
            begin
                TempMailingList.SetRange("Contact No.");
                Page.RunModal(Page::"Add Contacts to Mailing Group", TempMailingList);
            end;

            trigger OnPreDataItem()
            begin
                if MailingListCode = '' then
                    CurrReport.Break();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field(Purchase; bCheckPurchCont)
                {
                    ApplicationArea = All;
                    Caption = 'Purchase';
                }
                field(Sales; bCheckSalesCont)
                {
                    ApplicationArea = All;
                    Caption = 'Sales';
                }
                field("Job Contacts"; bCheckJobCont)
                {
                    ApplicationArea = All;
                    Caption = 'Job Contacts';
                }
            }
        }
    }

    labels { }

    trigger OnInitReport()
    begin
        bCheckPurchCont := true;
        bCheckSalesCont := true;
        bCheckJobCont := true;
    end;

    var
        MailingList: Record "Contact Mailing Group";
        TempMailingList: Record "Contact Mailing Group" temporary;
        JobCont: Record "KVSPSAJob Contact";
        PurchInv: Record "Purch. Inv. Header";
        bCheckJobCont: Boolean;
        bCheckPurchCont: Boolean;
        bCheckSalesCont: Boolean;
        MailingListCode: Code[10];
        tDateFilter: Text;

    internal procedure SetMailingList(pCode: Code[10])
    begin
        MailingListCode := pCode;
    end;

    local procedure InsertContact(ListCode: Code[10]; ContNo: Code[20])
    begin
        TempMailingList.Init();
        TempMailingList."Mailing Group Code" := ListCode;
        TempMailingList.Validate("Contact No.", ContNo);
        TempMailingList.Insert();
    end;

    local procedure IsInList(ListCode: Code[10]; ContNo: Code[20]): Boolean
    var
        lCont: Record Contact;
    begin
        lCont.Get(ContNo);
        // if lCont."E-Mail Allowed" = lCont."E-Mail Allowed"::No then
        //     exit(true);
        if lCont.HISBlocked then
            exit(true);
        if lCont."Exclude from Segment" then
            exit(true);

        TempMailingList.Reset();
        TempMailingList.SetRange("Mailing Group Code", ListCode);
        TempMailingList.SetRange("Contact No.", ContNo);
        if TempMailingList.FindFirst() then
            exit(true);

        MailingList.Reset();
        MailingList.SetRange("Mailing Group Code", ListCode);
        MailingList.SetRange("Contact No.", ContNo);
        if MailingList.FindFirst() then
            exit(true);

        exit(false);
    end;
}
