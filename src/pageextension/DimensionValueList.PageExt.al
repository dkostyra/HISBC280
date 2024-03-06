#pragma implicitwith disable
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
                Description = 'HIS NEw';
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
                Style = Strong;
                //StyleExpr = Emphasize;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISIdentification Code"; Rec."HISIdentification Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISResponsible Code"; Rec."HISResponsible Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
