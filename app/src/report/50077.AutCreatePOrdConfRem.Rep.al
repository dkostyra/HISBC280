report 50077 "Aut. Create P.Ord. Conf. Rem."
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Aut. Create P.Ord. Conf. Rem.';
    // ToDo : Check if Object still needed
    /*
    // HIS: Created (Probably Copy of 5048830)

    Caption = 'Create P.Ord. Conf. Rem.';
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "Buy-from Vendor No.", "No.") WHERE("Document Type" = CONST(Order), "KVSKBAPurchaseOrderType" = FILTER(<> 'WERKVERTRA'));
            RequestFilterFields = "Buy-from Vendor No.", "No.";
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.");
                DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("Outstanding Quantity" = FILTER(<> 0));
                RequestFilterFields = Type, "No.";

                trigger OnAfterGetRecord()
                begin

                    VendorChanged := "Purchase Header"."Buy-from Vendor No." <> LastVendorNo;
                    if VendorChanged then
                        Clear(CreatePurchOrdConfRem);
                    if CreatePurchOrdConfRem.Remind(
                         "Purchase Header", "Purchase Line", PurchOrdConfRemTerm, PurchOrdConfRemLevel, DateOfTheCurrentDay)
                    then begin
                        if VendorChanged then begin
                            if PurchOrdConfRemHeader."Vendor No." <> '' then begin
                                CreatePurchOrdConfRem.HeaderReminderLevelRefresh(PurchOrdConfRemHeader);
                                CreatePurchOrdConfRem.UpdateLines(PurchOrdConfRemHeader);
                            end;
                            CreatePurchOrdConfRem.CreatePurchOrdConRemHeader(
                              PurchOrdConfRemHeader, "Purchase Header", PurchOrdConfRemTerm, PurchOrdConfRemLevel, DateOfTheCurrentDay);
                            LastVendorNo := "Purchase Header"."Buy-from Vendor No.";
                            ReminderCounter := ReminderCounter + 1;
                        end;
                        CreatePurchOrdConfRem.CreatePurchOrdConRemLine(
                          PurchOrdConfRemHeader, "Purchase Header", "Purchase Line", PurchOrdConfRemTerm, PurchOrdConfRemLevel, DateOfTheCurrentDay);
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if not Vendor.Get("Buy-from Vendor No.") then
                    CurrReport.Skip;
                if Vendor.KVSKBAPOrdConfRemTermsCode = '' then
                    CurrReport.Skip;

                PurchOrdConfRemTerm.Get(Vendor.KVSKBAPOrdConfRemTermsCode);
            end;
        }
    }

    requestpage
    {
        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        NewPurchOrdConfRemHeader: Record KVSKBAPOrdConfRemHeader;
        RegRem: Report KVSKBAIssuePOrdConfRem;
    begin
        if PurchOrdConfRemHeader."Vendor No." <> '' then begin
            CreatePurchOrdConfRem.HeaderReminderLevelRefresh(PurchOrdConfRemHeader);
            CreatePurchOrdConfRem.UpdateLines(PurchOrdConfRemHeader);
        end;
        Commit;
        PurchOrdConfRemHeader.Reset;
        if PurchOrdConfRemHeader.FindSet then begin
            //NewPurchOrdConfRemHeader := PurchOrdConfRemHeader;
            //NewPurchOrdConfRemHeader.SETRECFILTER;
            RegRem.UseRequestPage(false);
            RegRem.RunModal;
            //     (REPORT::"Issue P.Ord. Conf. Rem.",TRUE,TRUE,NewPurchOrdConfRemHeader);
        end;
    end;

    trigger OnPreReport()
    begin
        LastVendorNo := '';
        DateOfTheCurrentDay := WorkDate;
        ReminderCounter := 0;
    end;

    var
        Text1140000: Label 'Changing P.Ord. Order   #1#########\';
        Text1140001: Label 'Changing Line          #2######';
        Text1140002: Label '%1 P.Ord. Conf. Rem.s had been created.';
        PurchOrdConfRemHeader: Record KVSKBAPOrdConfRemHeader;
        PurchOrdConfRemTerm: Record "KVSKBAPOrdConfRemTerm";
        PurchOrdConfRemLevel: Record "KVSKBAPOrdConfRemLevel";
        Vendor: Record Vendor;
        CreatePurchOrdConfRem: Codeunit "KVSKBACreatePOrdConfRem";
        Window: Dialog;
        ReminderCounter: Integer;
        LastVendorNo: Code[20];
        VendorChanged: Boolean;
        DateOfTheCurrentDay: Date;

        */
}
