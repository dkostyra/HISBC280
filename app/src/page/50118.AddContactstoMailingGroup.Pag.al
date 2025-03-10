page 50118 "Add Contacts to Mailing Group"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Add Contacts to Mailing Group';
    PageType = List;
    SourceTable = "Contact Mailing Group";
    SourceTableTemporary = true;
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Contact No."; Rec."Contact No.") { }
                field("Mailing Group Code"; Rec."Mailing Group Code") { }
                field("Contact Name"; Rec."Contact Name") { }
                field("Contact Company Name"; Rec."Contact Company Name") { }
                field("Mailing Group Description"; Rec."Mailing Group Description") { }
                field("E-Mail"; Rec."HISE-Mail") { }
                field(Address; Rec.HISAddress) { }
                field("Address 2"; Rec."HISAddress 2") { }
                field("Post Code"; Rec."HISPost Code") { }
                field(City; Rec.HISCity) { }
                field("First Name"; Rec."HISFirst Name") { }
                field(Surname; Rec.HISSurname) { }
                field("Job Title"; Rec."HISJob Title") { }
                field("Phone No."; Rec."HISPhone No.") { }
                field("Mobile Phone No."; Rec."HISMobile Phone No.") { }
                field("Country/Region Code"; Rec."HISCountry/Region Code") { }
                field("Language Code"; Rec."HISLanguage Code") { }
                field("Salesperson Code"; Rec."HISSalesperson Code") { }
                field("Salesperson Name"; Rec."HISSalesperson Name") { }
                field("Resource blocked"; Rec."HISResource blocked") { }
            }
        }
    }

    trigger OnClosePage()
    var
        MailingList: Record "Contact Mailing Group";
    begin
        if Rec.FindFirst() then
            if Confirm('Möchten Sie %1 Kontakte in die Verteilerliste %2 übernehmen?', true, Rec.Count, Rec."Mailing Group Code") then
                repeat
                    MailingList.Init();
                    MailingList."Mailing Group Code" := Rec."Mailing Group Code";
                    MailingList.Validate("Contact No.", Rec."Contact No.");
                    MailingList.Insert();
                until Rec.Next() = 0;
    end;
}
