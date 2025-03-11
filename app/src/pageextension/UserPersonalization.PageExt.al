pageextension 50191 HISUserPersonalization extends "User Personalization"
{
    actions
    {
        modify(CustomizedPages)
        {
            visible = false;
        }
        addafter(CustomizedPages)
        {
            action(HISCustomizedPages)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Customized Pages';
                Image = Link;
                ToolTip = 'View the list of pages that have been customized for the user role.';
                ObsoleteState = Pending;
                ObsoleteReason = 'Fixed in Base Application 25.5';
                ObsoleteTag = '25.5';
                trigger OnAction()
                var
                    AllProfilePageMetadata: Record "All Profile Page Metadata";
                begin
                    AllProfilePageMetadata.SetFilter("Profile ID", Rec."Profile ID");
                    Page.RunModal(Page::"Profile Customization List", AllProfilePageMetadata);
                end;
            }
        }
    }
}