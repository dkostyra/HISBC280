page 50022 "HISExcel Mapping List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Excel Mapping Header";
    SourceTableView = SORTING ("Nr.")
                      ORDER(Ascending)
                      WHERE (Status = CONST (Released));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Nr."; "Nr.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Main Table Description"; "Main Table Description")
                {
                }
                field("Date Filter"; "Date Filter")
                {
                }
                field("View Formula"; "View Formula")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Parameter Field Name"; "Parameter Field Name")
                {
                    Editable = false;
                }
                field("Parameter Field Value"; "Parameter Field Value")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Export)
            {
                Caption = 'Export';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    rp50053: Report "X 2 Excel";
                begin
                    CalcFields("Parameter Field Name");
                    rp50053.SetMainTable("Main Table No.", "Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal;
                end;
            }
            action(Import)
            {
                Caption = 'Import';
                Image = Import;
                Promoted = true;

                trigger OnAction()
                var
                    rp50053: Report "X 2 Excel";
                begin
                    CalcFields("Parameter Field Name");
                    rp50053.SetMainTable("Main Table No.", "Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal;
                end;
            }
        }
    }

    var
        Parameter: Text[50];
}

