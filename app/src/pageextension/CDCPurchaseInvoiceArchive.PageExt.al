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
            field(HISSystemCreatedBy; UserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
            field(HISSystemModifiedBy; UserManagement.GetUserByID(Rec.SystemModifiedBy))
            {
                Caption = 'Last Modification By';
                ApplicationArea = All;
            }
            field(HISSystemModifiedAt; Rec.SystemModifiedAt)
            {
                Caption = 'Last Modification On';
                ApplicationArea = All;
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

        addafter(RecordLinks)
        {
            part(HISCDCCaptureUI; HISCDCClientAddinPostInv)
            {
                Caption = 'Document';
                SubPageLink = "Pre-Assigned No." = FIELD("No.");
                SubPageView = SORTING("No.");
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Document Capture Setup" = R;
                Visible = false;
            }
        }
    }

    var
        UserManagement: Codeunit HISUserManagement;
}

