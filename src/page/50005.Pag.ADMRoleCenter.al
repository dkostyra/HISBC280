page 50005 "HIS ADM Role Center"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw      802          created

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(Control1900699908; "ES Activities")
                {
                }
                part("Session Log"; "Session Log")
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control1906259808; "ES Roles and Logins FactBox")
                {
                }
                part(Control1900585008; "ES FLADS FactBox")
                {
                }
                part(Control1000000003; "JQ Status Log")
                {
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Compare Login")
            {
                Caption = 'Compare Login';
                Image = Print;
                RunObject = Report "ES Compare Login";
            }
            action("Compare Permission Set")
            {
                Caption = 'Compare Permission Set';
                Image = Print;
                RunObject = Report "ES Compare Role";
            }
            action("Compare Recording")
            {
                Caption = 'Compare Recording';
                Image = Print;
                RunObject = Report "ES Compare Recording";
            }
            action("Compare Restore Point")
            {
                Caption = 'Compare Restore Point';
                Image = Print;
                RunObject = Report "ES Compare Restore Point";
            }
        }
        area(embedding)
        {
            action(Logins)
            {
                Caption = 'Logins';
                Image = TeamSales;
                RunObject = Page "ES Logins";
            }
            action("Permission Sets")
            {
                Caption = 'Permission Sets';
                Image = Components;
                RunObject = Page "ES Roles";
            }
            action("Permission Groups")
            {
                Caption = 'Permission Groups';
                Image = Components;
                RunObject = Page "ES Role Groups";
            }
            action("Company Groups")
            {
                Caption = 'Company Groups';
                Image = EntriesList;
                RunObject = Page "ES Company Groups";
            }
            action("Summary Permissions")
            {
                Caption = 'Summary Permissions';
                Image = EntriesList;
                RunObject = Page "ES Summary Permissions";
            }
            action("Summary Results")
            {
                Caption = 'Summary Results';
                Image = EntriesList;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "ES Summary Results";
            }
            action("User Security Setup")
            {
                Caption = 'User Security Setup';
                RunObject = Page "ES User Security Setup";
            }
            action("Group Members")
            {
                Caption = 'Group Members';
                Image = TeamSales;
                RunObject = Page "ES FLADS Group Members";
            }
            action("Field Level Security Codes")
            {
                Caption = 'Field Level Security Codes';
                Image = ListPage;
                RunObject = Page "ES Field Level Security Codes";
            }
            action("Data Security Codes")
            {
                Caption = 'Data Security Codes';
                Image = ListPage;
                RunObject = Page "ES Data Security Codes";
            }
            action("User Filters")
            {
                Caption = 'User Filters';
                Image = FilterLines;
                RunObject = Page "ES User Filters";
            }
        }
        area(sections)
        {
            group("Logins and Permissions")
            {
                Caption = 'Logins and Permissions';
                action(Action1240520008)
                {
                    Caption = 'Logins';
                    Image = TeamSales;
                    RunObject = Page "ES Logins";
                }
                action(Action1240520011)
                {
                    Caption = 'Permission Sets';
                    Image = Components;
                    RunObject = Page "ES Roles";
                }
                action(Action1240520009)
                {
                    Caption = 'Permission Groups';
                    Image = Components;
                    RunObject = Page "ES Role Groups";
                }
                action(Action1240520010)
                {
                    Caption = 'Company Groups';
                    RunObject = Page "ES Company Groups";
                }
                action(Action1240520089)
                {
                    Caption = 'Summary Permissions';
                    Image = EntriesList;
                    RunObject = Page "ES Summary Permissions";
                }
                action(Action1240520092)
                {
                    Caption = 'Summary Results';
                    Image = EntriesList;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "ES Summary Results";
                }
                action(Recordings)
                {
                    Caption = 'Recordings';
                    Image = TaskList;
                    RunObject = Page "ES Recordings";
                }
                action(Relations)
                {
                    Caption = 'Relations';
                    Image = Track;
                    RunObject = Page "ES Relations";
                }
                action("Table Relations")
                {
                    Caption = 'Table Relations';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST ("Table Relation");
                }
                action(Flowfields)
                {
                    Caption = 'Flowfields';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST (Flowfield);
                }
                action("Source Tables")
                {
                    Caption = 'Source Tables';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST ("Source Table");
                }
                action("Data Items")
                {
                    Caption = 'Data Items';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST ("Data Item");
                }
                action(Permissions)
                {
                    Caption = 'Permissions';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST (Permission);
                }
                action("Data Per Company")
                {
                    Caption = 'Data Per Company';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST ("Data Per Company");
                }
                action(PagePartID)
                {
                    Caption = 'PagePartID';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST (PagePartID);
                }
                action(Manual)
                {
                    Caption = 'Manual';
                    Image = Track;
                    RunObject = Page "ES Relations";
                    RunPageLink = Type = CONST (Manual);
                }
                action(Variables)
                {
                    Caption = 'Variables';
                    Image = Track;
                    RunObject = Page "ES Variables";
                }
                action("Global Variable")
                {
                    Caption = 'Global Variable';
                    Image = Track;
                    RunObject = Page "ES Variables";
                    RunPageLink = "Reference Type" = CONST ("Global Variable");
                }
                action("Local Variable")
                {
                    Caption = 'Local Variable';
                    Image = Track;
                    RunObject = Page "ES Variables";
                    RunPageLink = "Reference Type" = CONST ("Local Variable");
                }
                action(Parameter)
                {
                    Caption = 'Parameter';
                    Image = Track;
                    RunObject = Page "ES Variables";
                    RunPageLink = "Variable is a Parameter" = CONST (true);
                }
                action("Return Value")
                {
                    Caption = 'Return Value';
                    Image = Track;
                    RunObject = Page "ES Variables";
                    RunPageLink = "Return Value" = CONST (true);
                }
                separator(Action1240520031)
                {
                }
                action(Users)
                {
                    Caption = 'Users';
                    Image = TeamSales;
                    RunObject = Page "ES Windows Logins";
                }
                action("Permission Set Details")
                {
                    Caption = 'Permission Set Details';
                    Image = Components;
                    RunObject = Page "ES Role Details";
                }
                separator(Action1240520032)
                {
                }
                action("Restore Points")
                {
                    Caption = 'Restore Points';
                    Image = History;
                    RunObject = Page "ES Restore Points";
                }
                action("NAS Process Entries")
                {
                    Caption = 'NAS Process Entries';
                    RunObject = Page "ES NAS Process Entries";
                }
            }
            group("Field Level and Data Security")
            {
                Caption = 'Field Level and Data Security';
                action(Action1240520099)
                {
                    Caption = 'User Security Setup';
                    RunObject = Page "ES User Security Setup";
                }
                action(Action1240520004)
                {
                    Caption = 'Group Members';
                    RunObject = Page "ES FLADS Group Members";
                }
                action(Action1240520103)
                {
                    Caption = 'Field Level Security Codes';
                    Image = ListPage;
                    RunObject = Page "ES Field Level Security Codes";
                }
                action(Action1240520104)
                {
                    Caption = 'Data Security Codes';
                    Image = ListPage;
                    RunObject = Page "ES Data Security Codes";
                }
                action(Action1240520006)
                {
                    Caption = 'User Filters';
                    Image = FilterLines;
                    RunObject = Page "ES User Filters";
                }
                separator(Action1240520105)
                {
                }
                action(Action1240520107)
                {
                    Caption = 'Relations';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                }
                action("Editable")
                {
                    Caption = 'Editable';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST (Editable));
                }
                action(OnLookup)
                {
                    Caption = 'OnLookup';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST (OnLookup));
                }
                action("Source Table")
                {
                    Caption = 'Source Table';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST ("Source Table"));
                }
                action("Data Item")
                {
                    Caption = 'Data Item';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST ("Data Item"));
                }
                action(Action1240520077)
                {
                    Caption = 'PagePartID';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST (PagePartID));
                }
                action("Field Level and Data Security Changes")
                {
                    Caption = 'Field Level and Data Security Changes';
                    Image = Track;
                    RunObject = Page "ES FLADS Relations";
                    RunPageView = WHERE (Type = CONST ("FLADS Change"));
                }
                action(Controls)
                {
                    Caption = 'Controls';
                    Image = EntriesList;
                    RunObject = Page "ES FLADS Controls";
                }
                action(Action1000000001)
                {
                    Caption = 'NAS Process Entries';
                    RunObject = Page "ES NAS Process Entries";
                }
            }
            group(Live)
            {
                Caption = 'Live';
                action("Live Users")
                {
                    Caption = 'Live Users';
                    Image = TeamSales;
                    RunObject = Page "ES Live Windows Logins";
                }
                action("Live Permission Sets")
                {
                    Caption = 'Live Permission Sets';
                    Image = Components;
                    RunObject = Page "ES Live Roles";
                }
                action(Action1240520090)
                {
                    Caption = 'Summary Permissions';
                    Image = EntriesList;
                    RunObject = Page "ES Summary Permissions";
                }
                action(Action1240520093)
                {
                    Caption = 'Summary Results';
                    Image = EntriesList;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "ES Summary Results";
                }
                action("Live Objects")
                {
                    Caption = 'Live Objects';
                    Image = EntriesList;
                    RunObject = Page "ES Live Objects";
                }
                action("Live Object Informations")
                {
                    Caption = 'Live Object Informations';
                    Image = EntriesList;
                    RunObject = Page "ES Live Object Informations";
                }
                separator(Action1240520038)
                {
                }
                action("Live Companies")
                {
                    Caption = 'Live Companies';
                    RunObject = Page "ES Live Companies";
                }
                action("Live Relations")
                {
                    Caption = 'Live Relations';
                    Image = Track;
                    RunObject = Page "ES Live Relations";
                }
                action("Live Variables")
                {
                    Caption = 'Live Variables';
                    Image = Track;
                    RunObject = Page "ES Live Variables";
                }
                action(Sessions)
                {
                    Caption = 'Sessions';
                    RunObject = Page "ES Live Sessions";
                }
                action("Active Sessions")
                {
                    Caption = 'Active Sessions';
                    RunObject = Page "ES Active Sessions";
                }
                action("License Permissions")
                {
                    Caption = 'License Permissions';
                    Image = EntriesList;
                    RunObject = Page "ES License Permissions";
                }
                action("Permission Ranges")
                {
                    Caption = 'Permission Ranges';
                    Image = EntriesList;
                    RunObject = Page "ES License Permission Ranges";
                }
            }
        }
        area(processing)
        {
            separator(Tasks)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("Publish Permissions")
            {
                Caption = 'Publish Permissions';
                Image = CreateInteraction;
                RunObject = Page "ES Publish Permissions";
            }
            action("Copy Data Between Companies")
            {
                Caption = 'Copy Data Between Companies';
                Image = CopyLedgerToBudget;
                RunObject = Page "ES Copy Data Between Companies";
            }
            action("Update Summary Permissions")
            {
                Caption = 'Update Summary Permissions';
                Image = Refresh;
                RunObject = Page "ES Update Summary Permissions";
            }
            action("Launch Objects")
            {
                Caption = 'Launch Objects';
                Image = Start;
                RunObject = Page "ES Launch Objects";
            }
            action("Security Setup")
            {
                Caption = 'Security Setup';
                Image = Setup;
                RunObject = Page "ES Security Setup";
            }
            action("Field Level and Data Security Setup")
            {
                Caption = 'Field Level and Data Security Setup';
                Image = Setup;
                RunObject = Page "ES FLADS Setup";
            }
            action("Object Properties")
            {
                Caption = 'Object Properties';
                Image = EntriesList;
                RunObject = Page "ES Object Properties";
            }
            action("Summary Calculations")
            {
                Caption = 'Summary Calculations';
                RunObject = Page "ES Summary Calculations";
            }
            action("Job Queue Status Log")
            {
                Caption = 'Aufgabewarteschlange Status';
                RunObject = Page "JQ Status Log";
            }
            action("Session Log")
            {
                Caption = 'Anmeldungsprotokoll';
                RunObject = Page "Session Log";
            }
        }
    }
}

