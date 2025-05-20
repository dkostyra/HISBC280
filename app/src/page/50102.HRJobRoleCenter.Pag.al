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
            action(JobDifferingQuantity)
            {
                Caption = 'Job - Differing Quantities';
                Image = "Report";
                RunObject = report KVSPSAJobDifferingQuantities;
            }
            action(JobEffortToInvoice)
            {
                Caption = 'Job effort to invoice';
                Image = "Report";
                RunObject = report "KVSPSAJob Effort To Invoice";
            }
            action(JobQuotesPerCustomer)
            {
                Caption = 'Job Quotes per Customer';
                Image = "Report";
                RunObject = report "KVSPSAJob - Quotes per Contact";
            }
            action(JobOrdersPerCustomer)
            {
                Caption = 'Job Orders per Customer';
                Image = "Report";
                RunObject = report "KVSPSAJob - Orders per Cust.";
            }
            action(JobInvoicedPerPeriod)
            {
                Caption = 'Job Invoiced per Period';
                Image = "Report";
                RunObject = report KVSPSAJobInvoicedPerPeriod;
            }
            action(JobCustomerOEStatusList)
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
            action(PlannedAndQuoted)
            {
                Caption = 'Planned and Quoted';
                RunObject = page "Job List";
                RunPageView = where(Status = filter(Quote | Planning));
            }
            action(OnOrder)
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
            action(MainJobs)
            {
                Caption = 'Main Jobs';
                RunObject = page "KVSPSAMain Job List";
            }
            action(JobShipments)
            {
                Caption = 'Job Shipments';
                Image = Shipment;
                RunObject = page "KVSPSAJob Shipment List";
            }
            action(JobVendorShipments)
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
            action(ResourceGroups)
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
            group(JobArchiveGrp)
            {
                Caption = 'Job Archive';
                Image = FiledPosted;
                action(JobShipmentsList)
                {
                    Caption = 'Job Shipments';
                    Image = PostedShipment;
                    RunObject = page "KVSPSAPosted Job Shipment List";
                }
                action(PostedJobVendorShipment)
                {
                    Caption = 'Post. Job Vendor Shipments';
                    Image = PostedShipment;
                    RunObject = page KVSPSAPostedJobVendorShipment;
                }
                action(PostedZDECards)
                {
                    Caption = 'Post. ZDE-Cards';
                    Image = PostedTimeSheet;
                    RunObject = page "KVSPSAPost. ZDE-Card List";
                }
                action(JobRegisters)
                {
                    Caption = 'Job Registers';
                    Image = JobRegisters;
                    RunObject = page "Job Registers";
                }
            }
            group(TravelExpensesGrp)
            {
                Caption = 'Travel Expenses';
                Image = Travel;
                action(TravelRecording)
                {
                    Caption = 'Travel Recording';
                    Image = NewDocument;
                    RunObject = page "CRK List";
                }
                action(PostedTravelAccounts)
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
                action(SalesQuotes)
                {
                    Caption = 'Sales Quotes';
                    Image = Quote;
                    RunObject = page "Sales Quotes";
                }
                action(SalesOrders)
                {
                    Caption = 'Sales Orders';
                    Image = Document;
                    RunObject = page "Sales Order List";
                }
                action(SalesInvoices)
                {
                    Caption = 'Sales Invoices';
                    Image = Invoice;
                    RunObject = page "Sales Invoice List";
                }
                action(SalesCreditMemos)
                {
                    Caption = 'Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                }
                action(ArchSalesQuotes)
                {
                    Caption = 'Arch. Sales Quotes';
                    RunObject = page "Sales List Archive";
                    RunPageView = where("Document Type" = const(Quote));
                }
                action(ArchSalesOrders)
                {
                    Caption = 'Arch. Sales Orders';
                    RunObject = page "Sales List Archive";
                    RunPageView = where("Document Type" = const(Order));
                }
                action(PostedSalesInvoices)
                {
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Invoices";
                }
                action(PostedSalesCreditMemos)
                {
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = page "Posted Sales Credit Memos";
                }
                action(PostedSalesShipments)
                {
                    Caption = 'Posted Sales Shipments';
                    Image = PostedShipment;
                    RunObject = page "Posted Sales Shipments";
                }
                action(SalesInvoiceList)
                {
                    Caption = 'Sales Advance Invoice';
                    RunObject = page "Sales Invoice List";
                }
                action(AdvanceSalesCreditMemos)
                {
                    Caption = 'Advance Sales Credit Memos';
                    RunObject = page "Sales Credit Memos";
                }
            }
            group(Purchase)
            {
                Caption = 'Purchase';
                Image = Purchasing;
                action(PurchaseQuotes)
                {
                    Caption = 'Purchase Quotes';
                    RunObject = page "Purchase Quotes";
                }
                action(PurchaseOrders)
                {
                    Caption = 'Purchase Orders';
                    RunObject = page "Purchase Order List";
                }
                action(PurchaseInvoices)
                {
                    Caption = 'Purchase Invoices';
                    RunObject = page "Purchase Invoices";
                }
                action(PurchaseCreditMemos)
                {
                    Caption = 'Purchase Credit Memos';
                    RunObject = page "Purchase Credit Memos";
                }
                action(ArchPurchaseQuotes)
                {
                    Caption = 'Arch. Purchase Quotes';
                    RunObject = page "Purchase List Archive";
                    RunPageView = where("Document Type" = const(Quote));
                }
                action(ArchPurchaseOrders)
                {
                    Caption = 'Arch. Purchase Orders';
                    RunObject = page "Purchase List Archive";
                    RunPageView = where("Document Type" = const(Order));
                }
                action(PostPurchaseInvoices)
                {
                    Caption = 'Post. Purchase Invoices';
                    RunObject = page "Posted Purchase Invoices";
                }
                action(PostPurchaseCreditMemos)
                {
                    Caption = 'Post. Purchase Credit Memos';
                    RunObject = page "Posted Purchase Credit Memos";
                }
                action(PostPurchaseReceipts)
                {
                    Caption = 'Post. Purchase Receipts';
                    RunObject = page "Posted Purchase Receipts";
                }
            }
        }
        area(Processing)
        {
            action(JobJournal)
            {
                Caption = 'Job Journal';
                Image = JobJournal;
                RunObject = page "Job Journal";
            }
            action(ZDECard)
            {
                Caption = 'ZDE Card';
                Description = 'PSA019.stw';
                Image = Timesheet;
                RunObject = page "KVSPSAZDE-Card";
            }
            action(ZDETimeRecording)
            {
                Caption = 'ZDE Time Recording';
                Image = Timesheet;
                RunObject = page "KVSPSAZDE Time Recording";
            }
            action(SoftTerminalFullClientVacation)
            {
                Caption = 'Soft-Terminal Full-Client (Vacation...)';
                Image = History;
                RunObject = page SoftTerminalAbsenceTVX;
            }
            action(JobGLJournal)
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
            action(BudgetToDoSearch)
            {
                Caption = 'Budget ToDo Search';
                Image = Find;
                RunObject = page "KVSPSABudget ToDo Search";
            }
            action(JobAccounts)
            {
                Caption = 'Job Accounts';
                Image = Accounts;
                RunObject = page KVSPSAJobAccountScheduleNames;
            }
        }
    }
}
