pageextension 50648 HISCDCPurchaseInvoiceArchive extends "CDC Purchase Invoice Archive"
{
    layout
    {
        addafter(Status)
        {
            field("HISaWF - Project No."; Rec."HISaWF - Project No.") { ApplicationArea = All; }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center") { ApplicationArea = All; }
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
                ApplicationArea = All;
                Caption = 'Created On';
            }
            field(HISSystemModifiedBy; UserManagement.GetUserByID(Rec.SystemModifiedBy))
            {
                ApplicationArea = All;
                Caption = 'Last Modification By';
            }
            field(HISSystemModifiedAt; Rec.SystemModifiedAt)
            {
                ApplicationArea = All;
                Caption = 'Last Modification On';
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
                AccessByPermission = tabledata "CDC Document Capture Setup" = R;
                ApplicationArea = All;
                Caption = 'Document';
                SubPageLink = "Pre-Assigned No." = field("No.");
                SubPageView = sorting("No.");
                Visible = false;
            }
        }
    }

    var
        UserManagement: Codeunit HISUserManagement;
}
