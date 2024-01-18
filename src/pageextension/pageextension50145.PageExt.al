pageextension 50145 HISpageextension50145 extends "Posted Phys. Invt. Rec. List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Fields "Responsible Resource Name", "Recorded Resource Name"
    layout
    {
        addafter("Person Recorded")
        {
            field("HISResponsible Resource Name"; "Responsible Resource Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISRecording Resource Name"; "Recording Resource Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

