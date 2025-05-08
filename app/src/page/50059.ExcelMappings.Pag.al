page 50059 "HISExcel Mappings"
{
    ApplicationArea = All;
    Caption = 'Excel Mappings';
    PageType = List;
    SourceTable = "HISExcel Mapping Header";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = 50020;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Nr."; Rec."Nr.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Main Table No."; Rec."Main Table No.")
                {
                }
                field("Main Table Description"; Rec."Main Table Description")
                {
                }
                field("Import Sheet Name"; Rec."Import Sheet Name")
                {
                }
                field("Import Only"; Rec."Import Only")
                {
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
            // action(Card)
            // {
            //     Caption = 'Card';
            //     Image = Edit;
            //     trigger OnAction()
            //     begin
            //         Page.RunModal(Page::"HISExcel Mapping Card", Rec);
            //     end;
            // }
        }
    }
}