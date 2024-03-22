pageextension 50096 "HISDimension Value List" extends "Dimension Value List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS001  2020-03-25  DAKO    HIS052       New Fields "Description", "Job No.", "Responsible Name"
    // 002 HIS052  2020-12-14  DAKO    HIS052       New Fields "Job Cost Center", "Job Description",
    //                                              "Responsible Code", "Identification Code"
    layout
    {
        addafter("Consolidation Code")
        {
            field(HISDescription; Rec.HISDescription)
            {
                ApplicationArea = All;

            }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;

                DrillDown = false;
                Style = Strong;
                //StyleExpr = Emphasize;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISIdentification Code"; Rec."HISIdentification Code")
            {
                ApplicationArea = All;

            }
            field("HISResponsible Code"; Rec."HISResponsible Code")
            {
                ApplicationArea = All;

            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center")
            {
                ApplicationArea = All;

            }
        }
    }
}

