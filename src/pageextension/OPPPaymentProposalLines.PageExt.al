#pragma implicitwith disable
pageextension 50635 "HISOPP Payment Proposal Lines" extends "OPP Payment Proposal Lines"
{
    // #1..8
    //
    // HIS.DAKO CaptureUI Part Page integrated, Guarantee Statement No, Status
    layout
    {
        addafter("Shortcut Dimension 2 Code")
        {
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
                Visible = false;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
                Visible = false;
            }
        }
        // addfirst(FactBoxes)
        // {
        //     part(CaptureUI; "DC Client Addin - Post.-Inv.")
        //     {
        //         Caption = 'Document';
        //         Description = 'HIS New';
        //         SubPageLink = "No." = FIELD("Applies-to Doc. No.");
        //         SubPageView = SORTING("No.");
        //         Visible = false;
        //     }
        // }
    }

    //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //begin
    /*
    // HIS.DAKO++
    CurrPage.CaptureUI.PAGE.ClearImage;
    // HIS.DAKO--
    */
    //end;
}

#pragma implicitwith restore
