page 50064 HISGuarantors
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Guarantors';
    CardPageId = "HISGuarantor Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = HISGuarantor;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("No."; Rec."No.") { }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("E-Mail"; Rec."E-Mail") { }
                field("Online Url"; Rec."Online Url") { }
            }
        }
        area(FactBoxes)
        {

            systempart(Notes; Notes) { }
            part(DocumentFilesFactbox; "CDC Document Files Factbox") { }
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox) { }
        }
    }
    trigger OnOpenPage()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetDocument(Database::HISGuarantor, 0, Rec."No.", 0, false);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
    end;
}
