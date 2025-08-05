pageextension 50293 "HISShip-to Address" extends "Ship-to Address"
{
    layout
    {
        addlast(General)
        {
            field("HISInstallation Site"; Rec."HISInstallation Site")
            {
                ApplicationArea = All;
            }
        }
    }
}