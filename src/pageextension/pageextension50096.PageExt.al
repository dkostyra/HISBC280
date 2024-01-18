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
            field(HISDescription; Description)
            {
                Description = 'HIS NEw';
            }
            field("HISJob No."; "Job No.")
            {
                Description = 'HIS New';
                DrillDown = false;
                Style = Strong;
                StyleExpr = Emphasize;
            }
            field("HISJob Description"; "Job Description")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISIdentification Code"; "Identification Code")
            {
                Description = 'HIS New';
            }
            field("HISResponsible Code"; "Responsible Code")
            {
                Description = 'HIS New';
            }
            field("HISResponsible Name"; "Responsible Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISJob Cost center"; "Job Cost center")
            {
                Description = 'HIS New';
            }
        }
    }
}

