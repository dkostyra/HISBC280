
/*pageextension 50158 HISpageextension50158 extends "Delete User Personalization"
{
    
    actions
    {
        addfirst(processing)
        {
            action("HISCopy User Metadata")
            {
                Caption = 'Copy User Metadata...';
                Image = Copy;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;
                RunObject = Report "HIS Copy User Metadata";
            }
        }
    }
}

*/