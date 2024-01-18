page 5056854 "HISTerminal Upload List/T"
{
    Caption = 'Terminal Upload List';
    Editable = false;
    PageType = List;
    SourceTable = "Terminal Upload/T";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                }
                field("Terminal Interface"; "Terminal Interface")
                {
                    ApplicationArea = All;
                }
                field("Record"; Record)
                {
                    ApplicationArea = All;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                }
                field("Empl.Dat"; "Empl.Dat")
                {
                    ApplicationArea = All;
                }
                field("FDC-Scrap.Dat"; "FDC-Scrap.Dat")
                {
                    ApplicationArea = All;
                }
                field("GARBAGE.DAT"; "GARBAGE.DAT")
                {
                    ApplicationArea = All;
                }
                field("Source File"; "Source File")
                {
                    ApplicationArea = All;
                }
                field("Source Server"; "Source Server")
                {
                    ApplicationArea = All;
                }
                field("Entry Date"; "Entry Date")
                {
                    ApplicationArea = All;
                }
                field("Entry Time"; "Entry Time")
                {
                    ApplicationArea = All;
                }
                field("Entry User No."; "Entry User No.")
                {
                    ApplicationArea = All;
                }
                field("Processed Date"; "Processed Date")
                {
                    ApplicationArea = All;
                }
                field("Processed Time"; "Processed Time")
                {
                    ApplicationArea = All;
                }
                field("Processed User No."; "Processed User No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
}

