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
                Description = 'HIS New';
            }
        }
        addafter(Status)
        {
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                Description = 'KVS New';
            }
            field("HISTotal Cost Amount"; Rec."HISTotal Cost Amount")
            {
                Description = 'KVS New';
            }
        }
        addafter(Lines)
        {
            part("Spare Parts"; "HISAssembly Spare Parts")
            {
                Caption = 'Spare Parts';
                Description = 'HIS';
                SubPageLink = "No." = FIELD("No.");
            }
            part(Package; "HISAssembly Packing")
            {
                Caption = 'Package';
                Description = 'HIS';
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.", Type, "Line No.")
                              ORDER(Ascending)
                              WHERE(Type = CONST(Coverage));
            }
            part(Comments; "HISAssembly Comment Sub")
            {
                Caption = 'Comments';
                Description = 'HIS';
                SubPageLink = "Document Type" = FIELD("Document Type"),
                              "Document No." = FIELD("No."),
                              "Document Line No." = CONST(0);
            }
        }
    }
    actions
    {
        addafter("Order")
        {
            action(HISPrintDispositionList)
            {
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
                    AssemblyHeaderLoc.SetRecFilter;
                    REPORT.RunModal(REPORT::"Assembly Disposition List", true, false, AssemblyHeaderLoc);
                    // STOP KVS001.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore

