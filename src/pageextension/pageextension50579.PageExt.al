pageextension 50579 HISpageextension50579 extends "CASE-List Select/T"
{

    //Unsupported feature: Property Modification (Name) on ""CASE-List Select/T"(Page 5056808)".

    Caption = 'CASE List';

    //Unsupported feature: Property Modification (CardPageID) on ""CASE-List Select/T"(Page 5056808)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""CASE-List Select/T"(Page 5056808)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""CASE-List Select/T"(Page 5056808)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""CASE-List Select/T"(Page 5056808)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""CASE-List Select/T"(Page 5056808)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""CASE-List Select/T"(Page 5056808)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
            Style = Attention;
            StyleExpr = GbDescriptionRed;
        }
        modify(Description)
        {
            ApplicationArea = All;
            Style = Attention;
            StyleExpr = GbDescriptionRed;
        }
        modify("Description 2")
        {
            ApplicationArea = All;
            Style = Attention;
            StyleExpr = GbDescriptionRed;
        }
        modify("Time Processing Inactive")
        {
            ApplicationArea = All;
        }
        modify("Period Evaluation Inactive")
        {
            ApplicationArea = All;
        }
        modify("Back Calculation Inactive")
        {
            ApplicationArea = All;
        }
        modify("Org-Form 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Value from 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Value to 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Group No. 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Form NOT 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Form 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Value from 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Value to 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Group No. 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Form NOT 2")
        {
            ApplicationArea = All;
        }
        modify("All Days")
        {
            ApplicationArea = All;
        }
        modify("Period Evaluation")
        {
            ApplicationArea = All;
        }
        modify(Monday)
        {
            ApplicationArea = All;
        }
        modify(Tuesday)
        {
            ApplicationArea = All;
        }
        modify(Wednesday)
        {
            ApplicationArea = All;
        }
        modify(Thursday)
        {
            ApplicationArea = All;
        }
        modify(Friday)
        {
            ApplicationArea = All;
        }
        modify(Saturday)
        {
            ApplicationArea = All;
        }
        modify(Sunday)
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Pub. Holiday")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Pub. Holiday NOT")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Special Day NOT")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Special Day")
        {
            ApplicationArea = All;
        }
        addafter("Description 2")
        {
            field(HISHide; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
        addafter("Back Calculation Inactive")
        {
            field("HISFrom Date"; "From Date")
            {
                ApplicationArea = All;
                Caption = 'From Date';
            }
            field("HISTo Date"; "To Date")
            {
                ApplicationArea = All;
                Caption = 'To Date';
            }
        }
    }
    actions
    {

        addfirst(processing)
        {
            group("<Action9>")
            {
                Caption = 'F&unctions';
                action("<Action1113500106>")
                {
                    ApplicationArea = All;
                    Caption = 'With Hided';
                    Enabled = GbPermissionEnabled;
                    Image = AddContacts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500108>")
                {
                    ApplicationArea = All;
                    Caption = 'Without Hided';
                    Enabled = GbPermissionEnabled;
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500107>")
                {
                    ApplicationArea = All;
                    Caption = 'Hided reactivate';
                    Enabled = GbPermissionEnabled;
                    Image = DefaultFault;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
    }

    var
        GrCASE: Record "CASE/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
        [InDataSet]
        GbDescriptionRed: Boolean;


        //Unsupported feature: Code Insertion on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //begin
        /*
        GbDescriptionRed := false;
        DescriptionOnFormat;
        */
        //end;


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
        GuStdServices.TvUserAccessCheck('F5056325');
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

        Rec.SetRange(Rec.Hide,false);
        */
        //end;

    procedure DescriptionOnFormat()
    begin
        if ("Time Processing Inactive" = true) or
           ("Period Evaluation Inactive" = true) or
           ("Back Calculation Inactive" = true) then begin
            GbDescriptionRed := true;
        end;

        if ("From Date" <> 0D) and ("To Date" <> 0D) then begin
            if ("From Date" > Today) or ("To Date" < Today) then begin
                GbDescriptionRed := true;
            end;
        end;
    end;
}

