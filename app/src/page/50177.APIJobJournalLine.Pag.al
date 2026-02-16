page 50177 HISAPIJobJournalLine
{
    APIGroup = 'project';
    APIPublisher = 'his';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'apiJobJournalLine';
    DelayedInsert = true;
    EntityName = 'jobjournalLine';
    EntitySetName = 'jobJournalLines';
    PageType = API;
    SourceTable = "Job Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(journalTemplateName; Rec."Journal Template Name") { }
                field(journalBatchName; Rec."Journal Batch Name") { }
                field(lineNo; Rec."Line No.") { }
                field(jobNo; Rec."Job No.") { }
                field(workPackageCode; Rec."KVSPSAWork Package Code") { }
                field(postingDate; Rec."Posting Date") { }
                field(documentNo; Rec."Document No.") { }
                field(type; Rec.Type) { }
                field(no; Rec."No.") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
            }
        }
    }
}
