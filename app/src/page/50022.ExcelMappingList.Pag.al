page 50022 "HISExcel Mapping List"
{
    ApplicationArea = All;
    Caption = 'Excel Mapping List';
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
            repeater(RepeaterCtrl)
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
                field("Use Page Filter"; Rec."Use Page Filter") { }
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

                trigger OnAction()
                var
                    X2Excel: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    X2Excel.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name", Rec."Parameter Field Value 2", Rec."Parameter Field Name 2");
                    X2Excel.RunModal();
                end;
            }
            action(Import)
            {
                Caption = 'Import';
                Image = Import;

                trigger OnAction()
                var
                    X2Excel: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    X2Excel.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name", Rec."Parameter Field Value 2", Rec."Parameter Field Name 2");
                    X2Excel.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                actionref(Import_Promoted; Import)
                {
                }
            }
            group(Category_Process)
            {
                actionref(Export_Promoted; Export)
                {
                }
            }
        }
    }
}
