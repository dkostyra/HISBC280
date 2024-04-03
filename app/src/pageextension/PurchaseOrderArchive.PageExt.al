pageextension 50118 "HISPurchase Order Archive" extends "Purchase Order Archive"
{
    layout
    {
        addafter(Status)
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;

            }
        }
        addafter(PurchLinesArchive)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';

                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;

                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;

                    Editable = false;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;

                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;

                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;

                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;

                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;

                }
            }
        }
        addafter("Interaction Exist")
        {
            field(HISSystemCreatedBy; GlobalUserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
            field(HISSystemModifiedBy; GlobalUserManagement.GetUserByID(Rec.SystemModifiedBy))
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
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;

    var
        GlobalUserManagement: Codeunit HISUserManagement;

}

