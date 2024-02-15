#pragma implicitwith disable
pageextension 50648 HISpageextension50648 extends "CDC Purchase Invoice Archive"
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
                Description = 'HIS New';
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                Description = 'HIS New';
            }
        }
        addafter("Interaction Exist")
        {
            field("HISCreated by"; Rec."HISCreated by")
            {
                Description = 'HIS New';
            }
            field("HISCreated on"; Rec."HISCreated on")
            {
                Description = 'HIS New';
            }
            field("HISChanged by"; Rec."HISChanged by")
            {
                Description = 'HIS New';
            }
            field("HISChanged on"; Rec."HISChanged on")
            {
                Description = 'HIS New';
            }
        }
        addfirst(FactBoxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox")
            {
                SubPageLink = "Find Documents Using" = CONST("Document Reference"),
                              "Source Table No. Filter" = CONST(38),
                              "Source Subtype Filter" = FIELD("Document Type"),
                              "Source No. Filter" = FIELD("No.");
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

    var
        _HIS_: Boolean;
        CDCPurchInvHeaderInfo: Record "CDC Purch. Inv. Header Info.";
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
}

#pragma implicitwith restore

