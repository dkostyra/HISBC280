pageextension 50100 "HISAssembly Order" extends "Assembly Order"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter(Status)
        {
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                ApplicationArea = All;
            }
            field("HISTotal Cost Amount"; Rec."HISTotal Cost Amount")
            {
                ApplicationArea = All;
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
                Ellipsis = true;
                Image = "Report";

                trigger OnAction()
                var
                    AssemblyHeaderLoc: Record "Assembly Header";
                begin
                    AssemblyHeaderLoc := Rec;
                    AssemblyHeaderLoc.SetRecFilter();
                    Report.RunModal(Report::"HISAssembly Disposition List", true, false, AssemblyHeaderLoc);
                end;
            }
        }
    }
}

