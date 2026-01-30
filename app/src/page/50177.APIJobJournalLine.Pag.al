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
                field(id; Rec.SystemId) { }
                field(journalTemplateName; Rec."Journal Template Name") { }
                field(journalBatchName; Rec."Journal Batch Name") { }
                field(lineNo; Rec."Line No.") { }
                field(jobNo; Rec."Job No.") { }
                field(postingDate; Rec."Posting Date") { }
                field(documentNo; Rec."Document No.") { }
                field(type; Rec.Type) { }
                field(no; Rec."No.") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
                field(unitCost; Rec."Unit Cost") { }
                field(totalCost; Rec."Total Cost") { }
                field(unitPrice; Rec."Unit Price") { }
                field(totalPrice; Rec."Total Price") { }
            }
        }
    }
}
