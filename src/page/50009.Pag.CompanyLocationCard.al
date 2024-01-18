page 50009 "HISCompany Location Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     906          Created
    //                         910          Insert fields
    //                                      "Footer Logo", "Footer Text xxx"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS109  2020-08-12  DAKO    100057653    New Action for Document Text Translations
    // 002 HIS     2023-11-07  DAKO                 New Field "VAT Registration No."

    Caption = 'Company Location Card';
    PageType = Card;
    SourceTable = "Company Location";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    Importance = Promoted;
                }
                field(Name; Name)
                {
                }
                field("Name 2"; "Name 2")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Letter Short Address"; "Letter Short Address")
                {
                }
                field("VAT Registration No."; "VAT Registration No.")
                {
                }
                field("Footer Logo"; "Footer Logo")
                {
                }
            }
            group(Communication)
            {
                Caption = 'Communication';
                field("Phone No."; "Phone No.")
                {
                    Importance = Promoted;
                }
                field("Fax No."; "Fax No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Home Page"; "Home Page")
                {
                }
            }
            group(LeftColumn)
            {
                Caption = 'Document Footer Text Left Column';
                field("Footer Text Left 1"; "Footer Text Left 1")
                {
                }
                field("Footer Text Left 2"; "Footer Text Left 2")
                {
                }
                field("Footer Text Left 3"; "Footer Text Left 3")
                {
                }
                field("Footer Text Left 4"; "Footer Text Left 4")
                {
                }
                field("Footer Text Left 5"; "Footer Text Left 5")
                {
                }
                field("Footer Text Left 6"; "Footer Text Left 6")
                {
                }
                field("Footer Text Left 7"; "Footer Text Left 7")
                {
                }
                field("Footer Text Left 8"; "Footer Text Left 8")
                {
                }
                field("Footer Text Left 9"; "Footer Text Left 9")
                {
                }
            }
            group(CenterLeftColumn)
            {
                Caption = 'Document Footer Text Center Left Column';
                field("Footer Text Center-Left 1"; "Footer Text Center-Left 1")
                {
                }
                field("Footer Text Center-Left 2"; "Footer Text Center-Left 2")
                {
                }
                field("Footer Text Center-Left 3"; "Footer Text Center-Left 3")
                {
                }
                field("Footer Text Center-Left 4"; "Footer Text Center-Left 4")
                {
                }
                field("Footer Text Center-Left 5"; "Footer Text Center-Left 5")
                {
                }
                field("Footer Text Center-Left 6"; "Footer Text Center-Left 6")
                {
                }
                field("Footer Text Center-Left 7"; "Footer Text Center-Left 7")
                {
                }
            }
            group(CenterRightColumn)
            {
                Caption = 'Document Footer Text Center Right Column';
                field("Footer Text Center-Right 1"; "Footer Text Center-Right 1")
                {
                }
                field("Footer Text Center-Right 2"; "Footer Text Center-Right 2")
                {
                }
                field("Footer Text Center-Right 3"; "Footer Text Center-Right 3")
                {
                }
                field("Footer Text Center-Right 4"; "Footer Text Center-Right 4")
                {
                }
                field("Footer Text Center-Right 5"; "Footer Text Center-Right 5")
                {
                }
                field("Footer Text Center-Right 6"; "Footer Text Center-Right 6")
                {
                }
                field("Footer Text Center-Right 7"; "Footer Text Center-Right 7")
                {
                }
            }
            group(RightColumn)
            {
                Caption = 'Document Footer Text Right Column';
                field("Footer Text Right 1"; "Footer Text Right 1")
                {
                }
                field("Footer Text Right 2"; "Footer Text Right 2")
                {
                }
                field("Footer Text Right 3"; "Footer Text Right 3")
                {
                }
                field("Footer Text Right 4"; "Footer Text Right 4")
                {
                }
                field("Footer Text Right 5"; "Footer Text Right 5")
                {
                }
                field("Footer Text Right 6"; "Footer Text Right 6")
                {
                }
                field("Footer Text Right 7"; "Footer Text Right 7")
                {
                }
                field("Footer Text Right 8"; "Footer Text Right 8")
                {
                }
                field("Footer Text Right 9"; "Footer Text Right 9")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50007; Links)
            {
                Visible = false;
            }
            systempart(Control50006; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Doc. Text Translation")
            {
                Caption = 'Document Text Translatiions';

                trigger OnAction()
                var
                    rDocTextTrans: Record "Location Document Text";
                    fDocTextTrans: Page "Location Document Texts";
                begin
                    // HIS109.DAKO++
                    rDocTextTrans.SetRange("Company Location Code", Code);
                    fDocTextTrans.SetTableView(rDocTextTrans);
                    fDocTextTrans.RunModal;
                    // HIS109.DAKO--
                end;
            }
        }
    }
}

