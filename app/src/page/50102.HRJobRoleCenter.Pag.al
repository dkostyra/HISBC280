page 50102 "HISHR Job Role Center"
{
    ApplicationArea = All;
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                ShowCaption = false;
                part(MyPlanning; "KVSPSAMy Planning")
                {
                    AccessByPermission = tabledata "KVSPSAResource-Job Planning" = R;
                }
                part(Control5025864; "HISHR Job Time Activities") { }
            }
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5025887; "KVSPSAJob Performance")
                {
                    Visible = false;
                }
                part(Control5025875; "KVSPSAJob Controling List Part") { }
                part(Control5025863; "My Jobs") { }
                part(Control5025877; "KVSPSAMy Job-Budget ToDos") { }
                part(Control5025861; "My Customers") { }
                part(Control5025862; "KVSPSAMy Resources") { }
                part(Control50002; "aWF - To-do Activities") { }
                systempart(Control5025860; MyNotes) { }
                //part(Control5025889; "BI Browser")
                //{
                //    Visible = false;
                //}
                // part(Control5025888; "BI Dashboard")
                // {
                //     Visible = false;
                // }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action("<Report Job - Differing Quantity")
            {
                Caption = 'Job - Differing Quantities';
                Image = "Report";
                RunObject = report KVSPSAJobDifferingQuantities;
            }
            action("<Action1119300036>")
            {
                Caption = 'Job effort to invoice';
                Image = "Report";
                RunObject = report "KVSPSAJob Effort To Invoice";
            }
            action("Job Quotes per Customer")
            {
                Caption = 'Job Quotes per Customer';
                Image = "Report";
                RunObject = report "KVSPSAJob - Quotes per Contact";
            }
            action("Job Orders per Customer")
            {
                Caption = 'Job Orders per Customer';
                Image = "Report";
                RunObject = report "KVSPSAJob - Orders per Cust.";
            }
            action("Job Invoiced per Period")
            {
                Caption = 'Job Invoiced per Period';
                Image = "Report";
                RunObject = report KVSPSAJobInvoicedPerPeriod;
            }
            action("Job-Customer OE status list")
            {
                Caption = 'Job-Customer OE status list';
                Image = "Report";
                RunObject = report KVSPSAJobCustomerOEStatusList;
            }
        }
        area(embedding)
        {
            action(Jobs)
            {
                Caption = 'Jobs';
                Image = Job;
                RunObject = page "Job List";
            }
            action("Planned and Quoted")
            {
                Caption = 'Planned and Quoted';
                RunObject = page "Job List";
                RunPageView = where(Status = filter(Quote | Planning));
            }
            action("On Order")
            {
                Caption = 'On Order';
                Image = Document;
                RunObject = page "Job List";
                RunPageView = where(Status = filter(Open));
            }
            action(Completed)
            {
                Caption = 'Completed';
                RunObject = page "Job List";
                RunPageView = where(Status = filter(Completed));
            }
            action(Lost)
            {
                Caption = 'Lost';
                RunObject = page "Job List";
                RunPageView = where(HISLost = filter(true));
            }
            action("Main Jobs")
            {
                Caption = 'Main Jobs';
                RunObject = page "KVSPSAMain Job List";
            }
            action("Job Shipments")
            {
                Caption = 'Job Shipments';
                Image = Shipment;
                RunObject = page "KVSPSAJob Shipment List";
            }
            action("Job Vendor Shipments")
            {
                Caption = 'Job Vendor Shipments';
                Image = Shipment;
                RunObject = page "KVSPSAJob Vendor Shipment List";
            }
            action(Resources)
            {
                Caption = 'Resources';
                Image = Resource;
                RunObject = page "Resource List";
            }
            action("Resource Groups")
            {
                Caption = 'Resource Groups';
                RunObject = page "Resource Groups";
            }
            action(Items)
            {
                Caption = 'Items';
                Image = Item;
                RunObject = page "Item List";
            }
            action(Customers)
            {
                Caption = 'Customers';
                Image = Customer;
                RunObject = page "Customer List";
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
                    RunObject = page "KVSPSAPosted Job Shipment List";
                }
                action("<Action5025883>")
                {
                    Caption = 'Post. Job Vendor Shipments';
                    Image = PostedShipment;
                    RunObject = page KVSPSAPostedJobVendorShipment;
                }
                action("Post. ZDE-Cards")
                {
                    Caption = 'Post. ZDE-Cards';
                    Image = PostedTimeSheet;
                    RunObject = page "KVSPSAPost. ZDE-Card List";
                }
                action("Job Registers")
                {
                    Caption = 'Job Registers';
                    Image = JobRegisters;
                    RunObject = page "Job Registers";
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
                    RunObject = page "CRK List";
                }
                action("<Action5025852>")
                {
                    Caption = 'Posted Travel Accounts';
                    Image = Documents;
                    RunObject = page "CRK Posted Account List";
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
                    RunObject = page "Sales Quotes";
                }
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    Image = Document;
                    RunObject = page "Sales Order List";
                }
                action("Sales Invoices")
                {
                    Caption = 'Sales Invoices';
                    Image = Invoice;
                    RunObject = page "Sales Invoice List";
                }
                action("Sales Credit Memos")
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                }
                action("Arch. Sales Quotes")
                {
                    Caption = 'Arch. Sales Quotes';
                    RunObject = page "Sales List Archive";
                    RunPageView = where("Document Type" = const(Quote));
                }
                action("Arch. Sales Orders")
                {
                    Caption = 'Arch. Sales Orders';
                    RunObject = page "Sales List Archive";
                    RunPageView = where("Document Type" = const(Order));
                }
                action("<Action1119300013>")
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Invoices";
                }
                action("Posted Sales Credit Memos")
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Credit Memos";
                }
                action("Posted Sales Shipments")
                {
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                    RunObject = page "Posted Sales Shipments";
                }
                action("<Action5025867>")
                {
                    Caption = 'Sales Advance Invoice';
                    RunObject = page "Sales Invoice List";
                }
                action("Advance Sales Credit Memos")
                {
                    Caption = 'Advance Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                }
                // action("<Action5025869>")
                // {
                //     Caption = 'Adv. Sales Closing Credit Memos';
                //     RunObject = Page "Adv. Sales Clos.Credit Memos";
                // }
                // action("Posted Advance Sales Invoices")
                // {
                //     Caption = 'Posted Advance Sales Invoices';
                //     RunObject = Page "Posted Advance Sales Invoices";
                // }
                // action("Posted Adv. Sales Credit Memos")
                // {
                //     Caption = 'Posted Adv. Sales Credit Memos';
                //     RunObject = Page "Posted Adv. Sales Credit Memos";
                // }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action("Purchase Quotes")
                {
                    Caption = 'Purchase Quotes';
                    RunObject = page "Purchase Quotes";
                }
                action("Purchase Orders")
                {
                    Caption = 'Purchase Orders';
                    RunObject = page "Purchase Order List";
                }
                action("Purchase Invoices")
                {
                    Caption = 'Purchase Invoices';
                    RunObject = page "Purchase Invoices";
                }
                action("Purchase Credit Memos")
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = page "Purchase Credit Memos";
                }
                action("Arch. Purchase Quotes")
                {
                    Caption = 'Arch. Purchase Quotes';
                    RunObject = page "Purchase List Archive";
                    RunPageView = where("Document Type" = const(Quote));
                }
                action("Arch. Purchase Orders")
                {
                    Caption = 'Arch. Purchase Orders';
                    RunObject = page "Purchase List Archive";
                    RunPageView = where("Document Type" = const(Order));
                }
                action("Post. Purchase Invoices")
                {
                    Caption = 'Post. Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                }
                action("Post. Purchase Credit Memos")
                {
                    Caption = 'Post. Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                }
                action("Post. Purchase Receipts")
                {
                    Caption = 'Post. Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                }
                // separator(Action5025874) { }
                // action("Advance Purchase Invoices")
                // {
                //     Caption = 'Advance Purchase Invoices';
                //     RunObject = Page "Advance Purchase Invoices";
                // }
                // action("Advance Purchase Credit Memos")
                // {
                //     Caption = 'Advance Purchase Credit Memos';
                //     RunObject = Page "Advance Purchase Credit Memos";
                // }
                // action("<Action5025870>")
                // {
                //     Caption = 'Adv. Purchase Closing Credit Memos';
                //     RunObject = Page "Adv. Purchase Cl. Credit Memos";
                // }
                // action("Posted Adv. Purchase Invoices")
                // {
                //     Caption = 'Posted Adv. Purchase Invoices';
                //     RunObject = Page "Posted Adv. Purchase Invoices";
                // }
                // action("Post. AdvPurchase Credit Memos")
                // {
                //     Caption = 'Post. AdvPurchase Credit Memos';
                //     RunObject = Page "Post. AdvPurchase Credit Memos";
                // }
            }
        }
        area(Processing)
        {
            action("Job Journal")
            {
                Caption = 'Job Journal';
                Image = JobJournal;
                RunObject = page "Job Journal";
            }
            action("ZDE Card")
            {
                Caption = 'ZDE Card';
                Description = 'PSA019.stw';
                Image = Timesheet;
                RunObject = page "KVSPSAZDE-Card";
            }
            action("ZDE Time Recording")
            {
                Caption = 'ZDE Time Recording';
                Image = Timesheet;
                RunObject = page "KVSPSAZDE Time Recording";
            }
            action("Soft-Terminal Full-Client (Vacation...)")
            {
                Caption = 'Soft-Terminal Full-Client (Vacation...)';
                Image = History;
                RunObject = page SoftTerminalAbsenceTVX;
            }
            action("Job G/L Journal")
            {
                Caption = 'Job G/L Journal';
                Image = GLJournal;
                RunObject = page "Job G/L Journal";
            }
            action(Navigate)
            {
                Caption = 'Navigate';
                Image = Navigate;
                RunObject = page Navigate;
            }
            action("Budget ToDo Search")
            {
                Caption = 'Budget ToDo Search';
                Image = Find;
                RunObject = page "KVSPSABudget ToDo Search";
            }
            action("Job Accounts")
            {
                Caption = 'Job Accounts';
                Image = Accounts;
                RunObject = page KVSPSAJobAccountScheduleNames;
            }
        }
    }
}
