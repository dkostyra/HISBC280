report 50112 "Add Contacts to Mailing Group"
{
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

                if bCheckSalesCont then begin
                    if Cont.Get(Job."Sell-to Contact No.") then begin
                        if Cont.Type = Cont.Type::Person then begin
                            if not IsInList(MailingListCode, Cont."No.") then
                                InsertContact(MailingListCode, Cont."No.");
                        end else begin
                            ContPerson.SetRange("Company No.", Cont."No.");
                            ContPerson.SetRange(Type, ContPerson.Type::Person);
                            if ContPerson.FindSet then begin
                                repeat
                                    if not IsInList(MailingListCode, ContPerson."No.") then
                                        InsertContact(MailingListCode, ContPerson."No.");
                                until ContPerson.Next = 0;
                            end;
                        end;
                    end;
                end;
                if bCheckPurchCont then begin
                    tDateFilter := Job.GetFilter("Starting Date");
                    PurchInv.SetRange("KVSPSAJob No.", Job."No.");
                    PurchInv.SetFilter("Buy-from Contact No.", '<>%1', '');
                    if tDateFilter <> '' then
                        PurchInv.SetFilter("Posting Date", tDateFilter);
                    if PurchInv.FindSet then
                        repeat
                            if Cont.Get(PurchInv."Buy-from Contact No.") then begin
                                if Cont.Type = Cont.Type::Person then begin
                                    if not IsInList(MailingListCode, Cont."No.") then
                                        InsertContact(MailingListCode, Cont."No.");
                                end else begin
                                    ContPerson.SetRange("Company No.", Cont."No.");
                                    ContPerson.SetRange(Type, ContPerson.Type::Person);
                                    if ContPerson.FindSet then begin
                                        repeat
                                            if not IsInList(MailingListCode, ContPerson."No.") then
                                                InsertContact(MailingListCode, ContPerson."No.");
                                        until ContPerson.Next = 0;
                                    end;
                                end;
                            end;
                        until PurchInv.Next = 0;
                end;

                if bCheckJobCont then begin
                    JobCont.SetRange("Job No.", Job."No.");
                    if JobCont.FindSet then begin
                        repeat
                            if Cont.Get(JobCont."Contact No.") then begin
                                if Cont.Type = Cont.Type::Person then
                                    if not IsInList(MailingListCode, Cont."No.") then
                                        InsertContact(MailingListCode, Cont."No.");
                            end;
                        until JobCont.Next = 0;
                    end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                TempMailingList.SetRange("Contact No.");
                PAGE.RunModal(50118, TempMailingList);
            end;

            trigger OnPreDataItem()
            begin
                if MailingListCode = '' then
                    CurrReport.Break;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Purchase; bCheckPurchCont)
                {
                    Caption = 'Purchase';
                }
                field(Sales; bCheckSalesCont)
                {
                    Caption = 'Sales';
                }
                field("Job Contacts"; bCheckJobCont)
                {
                    Caption = 'Job Contacts';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        bCheckPurchCont := true;
        bCheckSalesCont := true;
        bCheckJobCont := true;
    end;

    var
        MailingListCode: Code[20];
        TempMailingList: Record "Contact Mailing Group" temporary;
        MailingList: Record "Contact Mailing Group";
        Cont: Record Contact;
        PurchInv: Record "Purch. Inv. Header";
        JobCont: Record "KVSPSAJob Contact";
        tDateFilter: Text[30];
        bCheckPurchCont: Boolean;
        bCheckSalesCont: Boolean;
        bCheckJobCont: Boolean;

    internal procedure SetMailingList(pCode: Code[20])
    begin
        MailingListCode := pCode;
    end;

    local procedure IsInList(ListCode: Code[20]; ContNo: Code[20]): Boolean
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

        TempMailingList.Reset;
        TempMailingList.SetRange("Mailing Group Code", ListCode);
        TempMailingList.SetRange("Contact No.", ContNo);
        if TempMailingList.FindFirst then
            exit(true);

        MailingList.Reset;
        MailingList.SetRange("Mailing Group Code", ListCode);
        MailingList.SetRange("Contact No.", ContNo);
        if MailingList.FindFirst then
            exit(true);

        exit(false);
    end;

    local procedure InsertContact(ListCode: Code[20]; ContNo: Code[20])
    begin
        TempMailingList.Init;
        TempMailingList."Mailing Group Code" := ListCode;
        TempMailingList.Validate("Contact No.", ContNo);
        TempMailingList.Insert;
    end;
}

