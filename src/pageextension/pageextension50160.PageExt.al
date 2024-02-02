/*pageextension 50160 HISpageextension50160 extends "Sales Order List"
// ToDo : Document Capture Integration
{
    actions
    {
        addfirst("O&rder")
        {
            action("HISDC Sales Order")
            {
                Caption = 'Show Sales Order with Image';
                Image = Picture;
                RunObject = Page "Sales Order with Image";
                RunPageLink = "No." = FIELD ("No.");
                RunPageOnRec = true;
                RunPageView = SORTING ("Document Type", "No.")
                              ORDER(Ascending)
                              WHERE ("Document Type" = CONST (Order));
            }
        }
    }
}
*/
