#pragma implicitwith disable
pageextension 50100 HISpageextension50100 extends "Assembly Order"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     920          Insert fields "Total Cost Amount","Total Weight"
    //                         955          Insert PageAction "PrintDispositionList"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS144  2020-10-27  DAKO    100061266    New Field "Description 2"
    // 002 HIS     2022-05-17  DAKO    Merge        New PartPages SpareParts,Package,Comments
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(Status)
        {
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotal Cost Amount"; Rec."HISTotal Cost Amount")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Lines)
        {
            part("Spare Parts"; "HISAssembly Spare Parts")
            {
                ApplicationArea = All;
                Caption = 'Spare Parts';
                Description = 'HIS';
                SubPageLink = "No." = field("No.");
            }
            part(Package; "HISAssembly Packing")
            {
                ApplicationArea = All;
                Caption = 'Package';
                Description = 'HIS';
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.", Type, "Line No.")
                              order(ascending)
                              where(Type = const(Coverage));
            }
            part(Comments; "HISAssembly Comment Sub")
            {
                ApplicationArea = All;
                Caption = 'Comments';
                Description = 'HIS';
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("No."),
                              "Document Line No." = const(0);
            }
        }
    }
    actions
    {
        addafter("Order")
        {
            action(HISPrintDispositionList)
            {
                ApplicationArea = All;
                Caption = 'Disposition List';
                Description = 'KVS New';
                Ellipsis = true;
                Image = "Report";

                trigger OnAction()
                var
                    AssemblyHeaderLoc: Record "Assembly Header";
                begin
                    // START KVS001.stw
                    AssemblyHeaderLoc := Rec;
                    AssemblyHeaderLoc.SetRecFilter();
                    Report.RunModal(Report::"HISAssembly Disposition List", true, false, AssemblyHeaderLoc);
                    // STOP KVS001.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore
