#pragma implicitwith disable
page 50022 "HISExcel Mapping List"
{
    ApplicationArea = All;
    Caption = 'Excel Mapping List';
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "HISExcel Mapping Header";
    SourceTableView = sorting("Nr.")
                      order(ascending)
                      where(Status = const(Released));
    UsageCategory = Lists;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Nr."; Rec."Nr.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Main Table Description"; Rec."Main Table Description") { }
                field("Date Filter"; Rec."Date Filter") { }
                field("View Formula"; Rec."View Formula")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Parameter Field Name"; Rec."Parameter Field Name")
                {
                    Editable = false;
                }
                field("Parameter Field Value"; Rec."Parameter Field Value")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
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
                    rp50053: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    rp50053.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal();
                end;
            }
            action(Import)
            {
                Caption = 'Import';
                Image = Import;
                Promoted = true;

                trigger OnAction()
                var
                    rp50053: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    rp50053.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal();
                end;
            }
        }
    }
}

#pragma implicitwith restore
