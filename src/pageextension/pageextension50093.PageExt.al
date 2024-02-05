#pragma implicitwith disable
pageextension 50093 HISpageextension50093 extends "Dimension Values"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS052  2020-01-30  DAKO    100049995    New Field "Description"
    // 002 HIS052  2020-03-17  DAKO    100049995    New page Action "Dimension Mapping", "No. of Sets Used"
    // 003 HIS052  2020-03-25  DAKO    100049995    New Fields "Job No.", "Responsible Name"
    // 004 HIS052  2020-05-25  DAKO    HIS052       New Fields "Job Cost Center", "Job Description",
    //                                              "Responsible Code", "Identification Code"
    // 005 HIS290  2021-06-17  DAKO    200050184    New Field "Admin. Project Code"
    // 006 HIS424  2022-03-30  DAKO    200069580    New Field and Function "Responsible Cost Center Code"
    layout
    {
        addafter("Consolidation Code")
        {
            field(HISDescription; Rec.HISDescription)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISIdentification Code"; Rec."HISIdentification Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISResponsible Code"; Rec."HISResponsible Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISResponsible Cost Center Code"; GetResponsibleCostCenter())
            {
                ApplicationArea = All;
                Caption = 'Responsible Cost Center Code';
                Editable = false;
                Visible = false;
            }
            field("HISNo. of Sets Used"; Rec."HISNo. of Sets Used")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAdmin. Project Code"; Rec."HISAdmin. Project Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Indent Dimension Values")
        {
            action("HISDimension Mapping")
            {
                ApplicationArea = All;
                Caption = 'Dimension Mapping';
                Description = 'KVS New';
                Image = MapAccounts;
                RunObject = page "HISDimension Mapping List";
                RunPageLink = "Dimension Code" = field("Dimension Code");
            }
        }
    }

    local procedure GetResponsibleCostCenter(): Code[20]
    var
        rRes: Record Resource;
    begin
        if Rec."HISResponsible Code" = '' then
            exit('');
        if not rRes.Get(Rec."HISResponsible Code") then
            exit('');
        exit(rRes."Global Dimension 1 Code");
    end;
}

#pragma implicitwith restore
