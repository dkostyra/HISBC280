#pragma implicitwith disable
pageextension 50096 HISpageextension50096 extends "Dimension Value List"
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
                Description = 'HIS NEw';
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                Description = 'HIS New';
                DrillDown = false;
                Style = Strong;
                //StyleExpr = Emphasize;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISIdentification Code"; Rec."HISIdentification Code")
            {
                Description = 'HIS New';
            }
            field("HISResponsible Code"; Rec."HISResponsible Code")
            {
                Description = 'HIS New';
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center")
            {
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore

