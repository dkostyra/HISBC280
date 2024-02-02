#pragma implicitwith disable
page 50063 "HISGuarantee Statement List"
{
    Caption = 'Guarantee Statement List';
    CardPageID = "HISGuarantee Statement Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISGuarantee Statement";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { }
                field(Type; Rec.Type) { }
                field("Job No."; Rec."Job No.") { }
                field("Cust. Vend. No."; Rec."Cust. Vend. No.") { }
                field("Cust. Vend. Name"; Rec."Cust. Vend. Name") { }
                field("Guarantee Number"; Rec."Guarantee Number") { }
                field("Guarantor Name"; Rec."Guarantor Name") { }
                field(Guarantor; Rec.Guarantor) { }
                field("Guarantee Type"; Rec."Guarantee Type") { }
                field("Correspondence Type"; Rec."Correspondence Type") { }
                field(Consumption; Rec.Consumption) { }
                field("Order Value"; Rec."Order Value") { }
                field("Guarantee Value"; Rec."Guarantee Value") { }
                field("Percent of Order Value"; Rec."Percent of Order Value") { }
                field("Begin Date"; Rec."Begin Date") { }
                field("Duration"; Rec.Duration) { }
                field("Ending Date"; Rec."Ending Date") { }
                field(Limited; Rec.Limited) { }
                field("Use attached Text"; Rec."Use attached Text") { }
                field("Sample Text of the Insurer"; Rec."Sample Text of the Insurer") { }
                field("Without Deposit"; Rec."Without Deposit") { }
                field("On first request"; Rec."On first request") { }
                field("without a reduction clause"; Rec."without a reduction clause") { }
                field(Status; Rec.Status) { }
            }
        }
        area(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
            }
            // ToDo :ECM File Plan Integration
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'KVS Visible TRUE';
            //     Visible = true;
            // }
            systempart(Control50028; Notes)
            {
            }
        }
    }

    actions
    {
    }

    // trigger OnAfterGetCurrRecord()
    // begin
    //     // START ECM001.stw
    //     if FilePlanActive then begin
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
    //         CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     // STOP ECM001.stw
    // end;

    trigger OnOpenPage()
    var
        //ECMManagementLoc: Codeunit "ECM Management";
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        // START ECM001.stw
        //FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"HISGuarantee Statement", 2);
        // STOP ECM001.stw
        // Start KVS001.TEN
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC then begin
            CurrPage.DocumentFilesFactbox.PAGE.SetDocument(DATABASE::"HISGuarantee Statement", 0, Rec."No.", 0, false);
        end;
        // Stop KVS001.TEN
    end;

    var
        FilePlanActive: Boolean;
        GeneralLib: Codeunit KVSKBAGeneralLib;
}

#pragma implicitwith restore

