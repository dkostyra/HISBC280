#pragma implicitwith disable
pageextension 50648 "HISCDCPurchaseInvoiceArchive" extends "CDC Purchase Invoice Archive"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    // 002 HIS272  2021-06-14  DAKO  200051824      DocumentFilesFactBox inserted (Using Link to find correct record now!)
    layout
    {
        addafter(Status)
        {
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Interaction Exist")
        {
            field("HISCreated by"; Rec."HISCreated by")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISCreated on"; Rec."HISCreated on")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISChanged by"; Rec."HISChanged by")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISChanged on"; Rec."HISChanged on")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addfirst(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Find Documents Using" = const("Document Reference"),
                              "Source Table No. Filter" = const(Database::"Purchase Header"),
#pragma warning disable AL0603
                              "Source Subtype Filter" = field("Document Type"),
#pragma warning restore AL0603
                              "Source No. Filter" = field("No.");
                Visible = true;
            }
        }
        // ToDo : DC Client AddIn
        // addafter(RecordLinks)
        // {
        //     part(CaptureUI; "DC Client Addin - Post.-Inv.")
        //     {
        //         Caption = 'Document';
        //         SubPageLink = "Pre-Assigned No." = FIELD("No.");
        //         SubPageView = SORTING("No.");
        //         Visible = false;
        //     }
        // }
    }
}

#pragma implicitwith restore
