pageextension 50044 "HISPurch. Cr. Memo Subform" extends "Purch. Cr. Memo Subform"
{
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
        addafter(ShortcutDimCode8)
        {
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
            }

            field(HISAdvance; Rec.KVSADVAdvance)
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISAdvance Document Type"; Rec."KVSADVAdvance Document Type")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISKVSADVAdvance Chain No."; Rec."KVSADVAdvance Chain No.")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }

            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addfirst("F&unctions")
        {
            group(HISDescription)
            {
                Caption = 'Description ...';

                action(HISKeepDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Keep Description';
                    ToolTip = 'Saves the value, so that the user is not asked if the purchase lines have to be recreated.';
                    Image = Description;
                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::KeepDescription);
                    end;
                }
                action(HISOverwriteDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Overwrite Description';
                    ToolTip = 'Saves the value, so that the user is not asked if the purchase lines have to be recreated.';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::OverwriteDescription);
                    end;
                }
            }
        }
        addlast("F&unctions")
        {
            // This function substitutes the modification on Field "KVSPSAPurch. Inv. Led. Entries" OnDrillDown (function KVSPSAShowPurchInvLederEntries)
            // where the update of Work Package and Qty. (Base) is done before
            // The function returns an error if update is not possible
            action(HISUpdateWorkPackageAndQtyFromPurchInvLedgerEntry)
            {
                ApplicationArea = All;
                Caption = 'Update Work Package and Qty. from Purch. Inv. Ledger Entry';
                Image = RefreshLines;

                trigger OnAction()
                begin
                    Rec.UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry();
                end;
            }
        }
    }
}
