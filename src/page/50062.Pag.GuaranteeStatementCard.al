#pragma implicitwith disable
page 50062 "HISGuarantee Statement Card"
{
    Caption = 'Guarantee Statement Card';
    CardPageID = "HISGuarantee Statement Card";
    PageType = Card;
    SourceTable = "HISGuarantee Statement";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field("Job No."; Rec."Job No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(Type; Rec.Type) { }
                field("Cust. Vend. No."; Rec."Cust. Vend. No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Cust. Vend. Name"; Rec."Cust. Vend. Name") { }
                field("Guarantee Number"; Rec."Guarantee Number") { }
                field(Guarantor; Rec.Guarantor)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Guarantor Name"; Rec."Guarantor Name") { }
                field("Guarantee Type"; Rec."Guarantee Type") { }
                field("Correspondence Type"; Rec."Correspondence Type") { }
                field("Order Value"; Rec."Order Value") { }
                field("Guarantee Value"; Rec."Guarantee Value") { }
                field("Percent of Order Value"; Rec."Percent of Order Value") { }
                field("Begin Date"; Rec."Begin Date") { }
                field("Duration"; Rec.Duration) { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Order No."; Rec."Order No.") { }
                field("Work Package Code"; Rec."Work Package Code")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("To-Do No."; Rec."To-Do No.")
                {

                    trigger OnValidate()
                    var
                        JobBudgetLine: Record "KVSPSA Job Budget Line";
                    begin
                        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                        JobBudgetLine.SetRange("To-Do No.", Rec."To-Do No.");

                        if JobBudgetLine.FindFirst then
                            Rec."Work Package Code" := JobBudgetLine."Work Package Code";

                        CurrPage.Update;
                    end;
                }
                field(Consumption; Rec.Consumption) { }
                field(Status; Rec.Status)
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Courier Tracking Number"; Rec."Courier Tracking Number") { }
            }
            group(Detail)
            {
                Caption = 'Detail';
                field(Limited; Rec.Limited) { }
                field("Use attached Text"; Rec."Use attached Text") { }
                field("Sample Text of the Insurer"; Rec."Sample Text of the Insurer") { }
                field("Without Deposit"; Rec."Without Deposit") { }
                field("On first request"; Rec."On first request") { }
                field("without a reduction clause"; Rec."without a reduction clause") { }
                field("Status changed at"; Rec."Status changed at") { }
                field("Status changed by"; Rec."Status changed by") { }
            }
            part(Control50028; "HISGuarantee ChangeLog Sub")
            {
                SubPageLink = "Primary Key Field 1 Value" = FIELD("No.");
            }
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'Hitlist';
            //     Visible = QueryActive;
            // }
        }
        area(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
                Visible = true;
            }
            // ToDo : ECM File Plan Integration
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'ECM';
            // }
            systempart(Control50036; Notes)
            {
            }
            systempart(Control50037; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        // ToDo : ECM File Plan Integration
        // // START ECM001.stw
        // if FilePlanActive then
        //     CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, false, CurrPage.ObjectId);
        // // STOP ECM001.stw
        // // Start KVS002
        // if QueryActive then
        //     CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
        // // Stop KVS002

        // Start KVS001.TEN
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC then begin
            CurrPage.DocumentFilesFactbox.PAGE.SetDocument(DATABASE::"HISGuarantee Statement", 0, Rec."No.", 0, false);
        end;
        // Stop KVS001.TEN
    end;

    // trigger OnModifyRecord(): Boolean
    // begin
    //     // Start KVS002
    //     if QueryActive then
    //         CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
    //     // Stop KVS002
    // end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Rec.GetFilter(Type) in ['Vendor', 'Kreditor'] then
            Rec.Type := Rec.Type::Vendor;
        Rec.Validate("Cust. Vend. No.", Rec.GetFilter("Cust. Vend. No."));
        Rec."Job No." := Rec.GetFilter("Job No.");
        if Rec.Type = Rec.Type::Vendor then
            Rec."Order No." := Rec.GetFilter("Order No.");
        if Rec.Type = Rec.Type::Customer then
            Rec.Status := 1;
    end;
    // ToDo ECM File Plan Integration
    // trigger OnNextRecord(Steps: Integer): Integer
    // begin
    //     // START ECM001.stw
    //     Rec.Next(Steps);
    //     if FilePlanActive then begin
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
    //         CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     // Start KVS002
    //     if QueryActive then begin
    //         CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
    //         CurrPage.QueryPart.PAGE.QueryAction();
    //     end;
    //     // Stop KVS002
    //     exit(Steps);
    //     // STOP ECM001.stw
    // end;

    // trigger OnOpenPage()
    // var
    //     ECMManagementLoc: Codeunit "HISECM Management";
    // begin
    //     // START ECM001.stw
    //     FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"HISGuarantee Statement", 2);
    //     QueryActive := ECMManagementLoc.ECMActive(ECMBridge.GetTableID(Rec.TableName), 1);
    //     // STOP ECM001.stw
    // end;

    var
        FilePlanActive: Boolean;
        QueryActive: Boolean;
    //ECMBridge: Codeunit ECMBridge;
    //GeneralLib: Codeunit "ECM Management";
}

#pragma implicitwith restore

