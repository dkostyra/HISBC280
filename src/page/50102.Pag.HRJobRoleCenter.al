page 50102 "HISHR Job Role Center"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     82           Created
    //                         153          Add Action for Lost Jobs
    //                         154          Add Open Forecast Part
    //                         237          added <aWF - To-do Activities>

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(MyPlanning; "My Planning")
                {
                    AccessByPermission = TableData "Resource-Job Planning" = R;
                    Description = 'KVS New';
                }
                part(Control5025864; "HR Job Activities")
                {
                }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5025887; "Job Performance")
                {
                    Visible = false;
                }
                part(Control5025875; "Job Controling List Part")
                {
                }
                part(Control5025863; "My Jobs")
                {
                }
                part(Control5025877; "My Job-Budget ToDos")
                {
                }
                part(Control5025861; "My Customers")
                {
                }
                part(Control5025862; "My Resources")
                {
                }
                part(Control50002; "aWF - To-do Activities")
                {
                }
                systempart(Control5025860; MyNotes)
                {
                }
                part(Control5025889; "BI Browser")
                {
                    Visible = false;
                }
                part(Control5025888; "BI Dashboard")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("<Report Job - Differing Quantity")
            {
                Caption = 'Job - Differing Quantities';
                Image = "Report";
                RunObject = Report "Job - Differing Quantities";
            }
            action("<Action1119300036>")
            {
                Caption = 'Job effort to invoice';
                Image = "Report";
                RunObject = Report "Job Effort To Invoice";
            }
            action("Job Quotes per Customer")
            {
                Caption = 'Job Quotes per Customer';
                Image = "Report";
                RunObject = Report "Job - Quotes per Contact";
            }
            action("Job Orders per Customer")
            {
                Caption = 'Job Orders per Customer';
                Image = "Report";
                RunObject = Report "Job - Orders per Cust.";
            }
            action("Job Invoiced per Period")
            {
                Caption = 'Job Invoiced per Period';
                Image = "Report";
                RunObject = Report "Job - Invoiced per Period";
            }
            action("Job-Customer OE status list")
            {
                Caption = 'Job-Customer OE status list';
                Image = "Report";
                RunObject = Report "Job-Customer OE Status List";
            }
        }
        area(embedding)
        {
            action(Jobs)
            {
                Caption = 'Jobs';
                Image = Job;
                RunObject = Page "Job List";
            }
            action("Planned and Quoted")
            {
                Caption = 'Planned and Quoted';
                RunObject = Page "Job List";
                RunPageView = WHERE (Status = FILTER (Quote | Planning));
            }
            action("On Order")
            {
                Caption = 'On Order';
                Image = Document;
                RunObject = Page "Job List";
                RunPageView = WHERE (Status = FILTER (Open));
            }
            action(Completed)
            {
                Caption = 'Completed';
                RunObject = Page "Job List";
                RunPageView = WHERE (Status = FILTER (Completed));
            }
            action(Lost)
            {
                Caption = 'Lost';
                Description = 'KVS New';
                RunObject = Page "Job List";
                RunPageView = WHERE (Status = FILTER (Lost));
            }
            action("Main Jobs")
            {
                Caption = 'Main Jobs';
                RunObject = Page "Main Job List";
            }
            action("Job Shipments")
            {
                Caption = 'Job Shipments';
                Image = Shipment;
                RunObject = Page "Job Shipment List";
            }
            action("Job Vendor Shipments")
            {
                Caption = 'Job Vendor Shipments';
                Image = Shipment;
                RunObject = Page "Job Vendor Shipment List";
            }
            action(Resources)
            {
                Caption = 'Resources';
                Image = Resource;
                RunObject = Page "Resource List";
            }
            action("Resource Groups")
            {
                Caption = 'Resource Groups';
                RunObject = Page "Resource Groups";
            }
            action(Items)
            {
                Caption = 'Items';
                Image = Item;
                RunObject = Page "Item List";
            }
            action(Customers)
            {
                Caption = 'Customers';
                Image = Customer;
                RunObject = Page "Customer List";
            }
        }
        area(sections)
        {
            group("<Action5025881>")
            {
                Caption = 'Job Archive';
                Image = FiledPosted;
                action("<Action5025882>")
                {
                    Caption = 'Job Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Job Shipment List";
                }
                action("<Action5025883>")
                {
                    Caption = 'Post. Job Vendor Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Post. Job Vendor Shipment List";
                }
                action("Post. ZDE-Cards")
                {
                    Caption = 'Post. ZDE-Cards';
                    Image = PostedTimeSheet;
                    RunObject = Page "Post. ZDE-Card List";
                }
                action("Job Registers")
                {
                    Caption = 'Job Registers';
                    Image = JobRegisters;
                    RunObject = Page "Job Registers";
                }
            }
            group("<Action5025850>")
            {
                Caption = 'Travel Expenses';
                Image = Travel;
                action("Travel Recording")
                {
                    Caption = 'Travel Recording';
                    Image = NewDocument;
                    RunObject = Page "CRK List";
                }
                action("<Action5025852>")
                {
                    Caption = 'Posted Travel Accounts';
                    Image = Documents;
                    RunObject = Page "CRK Posted Account List";
                }
            }
            group(Sales)
            {
                Caption = 'Sales';
                Image = Sales;
                action("Sales Quotes")
                {
                    Caption = 'Sales Quotes';
                    Image = Quote;
                    RunObject = Page "Sales Quotes";
                }
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    Image = Document;
                    RunObject = Page "Sales Order List";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    Image = Invoice;
                    RunObject = Page "Sales Invoice List";
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = Page "Sales Credit Memos";
                }
                separator(History)
                {
                    Caption = 'History';
                }
                action("Arch. Sales Quotes")
                {
                    Caption = 'Arch. Sales Quotes';
                    RunObject = Page "Sales List Archive";
                    RunPageView = WHERE ("Document Type" = CONST (Quote));
                }
                action("Arch. Sales Orders")
                {
                    Caption = 'Arch. Sales Orders';
                    RunObject = Page "Sales List Archive";
                    RunPageView = WHERE ("Document Type" = CONST (Order));
                }
                action("<Action1119300013>")
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                }
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Sales Shipments";
                }
                separator("Advance Payment")
                {
                    Caption = 'Advance Payment';
                    IsHeader = true;
                }
                action("<Action5025867>")
                {
                    Caption = 'Sales Advance Invoice';
                    RunObject = Page "Advance Sales Invoices";
                }
                action("Advance Sales Credit Memos")
                {
                    Caption = 'Advance Sales Credit Memos';
                    RunObject = Page "Advance Sales Credit Memos";
                }
                action("<Action5025869>")
                {
                    Caption = 'Adv. Sales Closing Credit Memos';
                    RunObject = Page "Adv. Sales Clos.Credit Memos";
                }
                action("Posted Advance Sales Invoices")
                {
                    Caption = 'Posted Advance Sales Invoices';
                    RunObject = Page "Posted Advance Sales Invoices";
                }
                action("Posted Adv. Sales Credit Memos")
                {
                    Caption = 'Posted Adv. Sales Credit Memos';
                    RunObject = Page "Posted Adv. Sales Credit Memos";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action("Purchase Quotes")
                {
                    Caption = 'Purchase Quotes';
                    RunObject = Page "Purchase Quotes";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    RunObject = Page "Purchase Order List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                    RunObject = Page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = Page "Purchase Credit Memos";
                }
                separator(Action5025873)
                {
                }
                action("Arch. Purchase Quotes")
                {
                    Caption = 'Arch. Purchase Quotes';
                    RunObject = Page "Purchase List Archive";
                    RunPageView = WHERE ("Document Type" = CONST (Quote));
                }
                action("Arch. Purchase Orders")
                {
                    Caption = 'Arch. Purchase Orders';
                    RunObject = Page "Purchase List Archive";
                    RunPageView = WHERE ("Document Type" = CONST (Order));
                }
                action("Post. Purchase Invoices")
                {
                    Caption = 'Post. Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Post. Purchase Credit Memos")
                {
                    Caption = 'Post. Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                }
                action("Post. Purchase Receipts")
                {
                    Caption = 'Post. Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                separator(Action5025874)
                {
                }
                action("Advance Purchase Invoices")
                {
                    Caption = 'Advance Purchase Invoices';
                    RunObject = Page "Advance Purchase Invoices";
                }
                action("Advance Purchase Credit Memos")
                {
                    Caption = 'Advance Purchase Credit Memos';
                    RunObject = Page "Advance Purchase Credit Memos";
                }
                action("<Action5025870>")
                {
                    Caption = 'Adv. Purchase Closing Credit Memos';
                    RunObject = Page "Adv. Purchase Cl. Credit Memos";
                }
                action("Posted Adv. Purchase Invoices")
                {
                    Caption = 'Posted Adv. Purchase Invoices';
                    RunObject = Page "Posted Adv. Purchase Invoices";
                }
                action("Post. AdvPurchase Credit Memos")
                {
                    Caption = 'Post. AdvPurchase Credit Memos';
                    RunObject = Page "Post. AdvPurchase Credit Memos";
                }
            }
        }
        area(processing)
        {
            action("Job Journal")
            {
                Caption = 'Job Journal';
                Image = JobJournal;
                RunObject = Page "Job Journal";
            }
            action("ZDE Card")
            {
                Caption = 'ZDE Card';
                Description = 'PSA019.stw';
                Image = Timesheet;
                RunObject = Page "ZDE-Card";
            }
            action("ZDE Time Recording")
            {
                Caption = 'ZDE Time Recording';
                Image = Timesheet;
                RunObject = Page "ZDE Time Recording";
            }
            action("Soft-Terminal Full-Client (Vacation...)")
            {
                Caption = 'Soft-Terminal Full-Client (Vacation...)';
                Image = History;
                RunObject = Page "Soft-Terminal/T";
            }
            action("Job G/L Journal")
            {
                Caption = 'Job G/L Journal';
                Image = GLJournal;
                RunObject = Page "Job G/L Journal";
            }
            action(Navigate)
            {
                Caption = 'Navigate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
            action("Budget ToDo Search")
            {
                Caption = 'Budget ToDo Search';
                Image = Find;
                RunObject = Page "Budget ToDo Search";
            }
            action("Job Accounts")
            {
                Caption = 'Job Accounts';
                Image = Accounts;
                RunObject = Page "Job Account Schedule Names";
            }
        }
    }
}

