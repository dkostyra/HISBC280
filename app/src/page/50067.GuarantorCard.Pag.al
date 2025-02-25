page 50067 "HISGuarantor Card"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Guarantor Card';
    PageType = Card;
    SourceTable = HISGuarantor;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("Online Url"; Rec."Online Url") { }
                field("E-Mail"; Rec."E-Mail") { }
            }
        }
        area(FactBoxes)
        {

            systempart(Links; Links)
            {
                Visible = false;
            }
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
