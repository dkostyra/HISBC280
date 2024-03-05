#pragma implicitwith disable
page 50036 "HISAudit List"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit List';
    CardPageId = "HISAudit Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Header";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { }
                field(Description; Rec.Description) { }
                field("Audit Type Code"; Rec."Audit Type Code") { }
                field("Audit Type"; Rec."Audit Type") { }
                field("Audit Reference"; Rec."Audit Reference") { }
                field("Job No."; Rec."Job No.") { }
                field("Job Description"; Rec."Job Description") { }
                field("Job Status"; Rec."Job Status") { }
                field(IgnoreJobStatus; Rec.IgnoreJobStatus) { }
                field("Document Type"; Rec."Document Type") { }
                field("Document No."; Rec."Document No.") { }
                field("Document Date"; Rec."Document Date") { }
                field("Date"; Rec.Date) { }
                field(Rating; Rec.Rating)
                {
                    Caption = 'Rating %';
                }
                field(Status; Rec.Status) { }
                field("Contact No."; Rec."Contact No.") { }
                field("Contact Name"; Rec."Contact Name") { }
                field("Purchase Order Type"; Rec."Purchase Order Type") { }
            }
        }
    }
}

#pragma implicitwith restore
