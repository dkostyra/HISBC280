page 50118 "Add Contacts to Mailing Group"
{
    PageType = List;
    SourceTable = "Contact Mailing Group";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Contact No."; "Contact No.")
                {
                }
                field("Mailing Group Code"; "Mailing Group Code")
                {
                }
                field("Contact Name"; "Contact Name")
                {
                }
                field("Contact Company Name"; "Contact Company Name")
                {
                }
                field("Mailing Group Description"; "Mailing Group Description")
                {
                }
                field("E-Mail"; "E-Mail")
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
                field("First Name"; "First Name")
                {
                }
                field(Surname; Surname)
                {
                }
                field("Job Title"; "Job Title")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field("Mobile Phone No."; "Mobile Phone No.")
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Language Code"; "Language Code")
                {
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                }
                field("Salesperson Name"; "Salesperson Name")
                {
                }
                field("Resource blocked"; "Resource blocked")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnClosePage()
    var
        MailingList: Record "Contact Mailing Group";
    begin
        if FindFirst then begin
            if Confirm('Möchten Sie %1 Kontakte in die Verteilerliste %2 übernehmen?', true, Count, Rec."Mailing Group Code") then begin
                repeat
                    MailingList.Init;
                    MailingList."Mailing Group Code" := "Mailing Group Code";
                    MailingList.Validate("Contact No.", "Contact No.");
                    MailingList.Insert;
                until Next = 0;
            end;
        end;
    end;
}

