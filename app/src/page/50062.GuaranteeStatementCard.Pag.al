page 50062 "HISGuarantee Statement Card"
{
    ApplicationArea = All;
    Caption = 'Guarantee Statement Card';
    CardPageId = "HISGuarantee Statement Card";
    PageType = Card;
    SourceTable = "HISGuarantee Statement";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Job No."; Rec."Job No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Type; Rec.Type) { }
                field("Cust. Vend. No."; Rec."Cust. Vend. No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Cust. Vend. Name"; Rec."Cust. Vend. Name") { }
                field("Guarantee Number"; Rec."Guarantee Number") { }
                field(Guarantor; Rec.Guarantor)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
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
                        CurrPage.Update();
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

                        if JobBudgetLine.FindFirst() then
                            Rec."Work Package Code" := JobBudgetLine."Work Package Code";

                        CurrPage.Update();
                    end;
                }
                field(Consumption; Rec.Consumption) { }
                field(Status; Rec.Status)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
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
                SubPageLink = "Primary Key Field 1 Value" = field("No.");
            }
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'Hitlist';
            //     Visible = QueryActive;
            // }
        }
        area(FactBoxes)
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
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
            }
        }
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
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetDocument(Database::"HISGuarantee Statement", 0, Rec."No.", 0, false);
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
    var
        PartnerType: enum HISPartnerType;
    begin
        if evaluate(PartnerType, Rec.GetFilter(Type)) then
            Rec.Type := PartnerType;

        Rec.Validate("Cust. Vend. No.", Rec.GetFilter("Cust. Vend. No."));
        Rec."Job No." := Rec.GetFilter("Job No.");
        if Rec.Type = Enum::HISPartnerType::Vendor then
            Rec."Order No." := Rec.GetFilter("Order No.");
        if Rec.Type = Enum::HISPartnerType::Customer then
            Rec.Status := Enum::HISGuaranteeStatementStatus::"Not yet applied";
    end;
    //ECMBridge: Codeunit ECMBridge;
    //GeneralLib: Codeunit "ECM Management";
}

