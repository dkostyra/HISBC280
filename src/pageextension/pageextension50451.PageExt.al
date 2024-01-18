pageextension 50451 HISpageextension50451 extends "Log List/T"
{
    layout
    {
        modify("Process No.")
        {
            ApplicationArea = All;
        }
        modify("Entry Date")
        {
            ApplicationArea = All;
        }
        modify("Entry Time")
        {
            ApplicationArea = All;
        }
        modify("Created by User No.")
        {
            ApplicationArea = All;
        }
        modify("From Period Date")
        {
            ApplicationArea = All;
        }
        modify("To Period Date")
        {
            ApplicationArea = All;
        }
        modify("Function Code")
        {
            ApplicationArea = All;
        }
        modify("Function Description")
        {
            ApplicationArea = All;
        }
        modify("Pay Group Filter")
        {
            ApplicationArea = All;
        }
        modify(Company)
        {
            ApplicationArea = All;
        }
        modify("Processed Process No.")
        {
            ApplicationArea = All;
        }
        modify(FillPayJournal)
        {
            ApplicationArea = All;
        }
        modify(CreateValuesCarFwd)
        {
            ApplicationArea = All;
        }
        modify(FillFDCJournal)
        {
            ApplicationArea = All;
        }
        modify(AddedValuesAutomatically)
        {
            ApplicationArea = All;
        }
        modify("Employee Filter")
        {
            ApplicationArea = All;
        }
        modify("Department Filter")
        {
            ApplicationArea = All;
        }
        modify("Division Filter")
        {
            ApplicationArea = All;
        }
        modify("Activity Filter")
        {
            ApplicationArea = All;
        }
        modify("Company Filter")
        {
            ApplicationArea = All;
        }
        modify("Group 1 Filter")
        {
            ApplicationArea = All;
        }
        modify("Group 2 Filter")
        {
            ApplicationArea = All;
        }
        modify("Group 3 Filter")
        {
            ApplicationArea = All;
        }
        modify("Time Object Filter")
        {
            ApplicationArea = All;
        }
        modify("Period Date + 1 Inactive")
        {
            ApplicationArea = All;
        }
        modify("Process No. marked")
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbLog then begin
          Rec.SetCurrentKey(Rec."Process No.");
          Rec.SetRange(Rec."Table Name",Rec."Table Name"::"Log/T");
          if Rec.Find('+') then;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;

        #1..3
          if Rec.FindLast then;
        end;
        */
        //end;
}

