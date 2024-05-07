report 50210 "HISZerberus Sanction Check Log"
{
    ApplicationArea = All;
    Caption = 'Zerberus Sanction Check Log';
    // ToDo : Zerberus Sanction Check    ApplicationArea = All;

    /*
        // ---------------------------------------------------------------
        // KUMAVISION
        // ---------------------------------------------------------------
        // No. Date        Dev     ToDo         Description
        // ---------------------------------------------------------------
        // 001 2021-11-18  stw     209          Created
        DefaultLayout = RDLC;
        RDLCLayout = './src/layout/ZerberusSanctionCheckLog.rdlc';

        Caption = 'Zerberus Sanction Check Log';

        dataset
        {
            dataitem(SingleRowData; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(COMPANYNAME; CompanyName)
                {
                }
                column(DataItemsFilters; GetDataItemsFilters)
                {
                    IncludeCaption = false;
                }
            }
            dataitem("Sanction Data Protocol"; "hisSanction Data Protocol")
            {
                //The property 'DataItemTableView' shouldn't have an empty value.
                //DataItemTableView = '';
                PrintOnlyIfDetail = false;
                RequestFilterFields = "Transaction No.", Type, "No.";
                column(TransactionNo_SanctionDataProtocol; "Transaction No.")
                {
                    IncludeCaption = true;
                }
                column(Type_SanctionDataProtocol; Type)
                {
                    IncludeCaption = true;
                }
                column(No_SanctionDataProtocol; "No.")
                {
                    IncludeCaption = true;
                }
                column(OutName_SanctionDataProtocol; "Out. Name")
                {
                    IncludeCaption = true;
                }
                column(OutCity_SanctionDataProtocol; "Out. City")
                {
                    IncludeCaption = true;
                }
                column(OutCountryCode_SanctionDataProtocol; "Out. Country Code")
                {
                    IncludeCaption = true;
                }
                column(OutAddress_SanctionDataProtocol; "Out. Address")
                {
                    IncludeCaption = true;
                }
                column(PosOfAuditLogID_SanctionDataProtocol; "Position of the audit log ID")
                {
                    IncludeCaption = true;
                }
                column(DateOfCheck_SanctionDataProtocol; "Date of the check in Zerberus")
                {
                    IncludeCaption = true;
                }
                column(TimeOfTest_SanctionDataProtocol; "Time of testing in Zerberus")
                {
                    IncludeCaption = true;
                }
                column(SAPUserID_SanctionDataProtocol; "SAP User ID")
                {
                    IncludeCaption = true;
                }
                column(StatusAddrCheck_SanctionDataProtocol; "Status Address Check Zerberus")
                {
                    IncludeCaption = true;
                }
                column(VersionNoSCheck_SanctionDataProtocol; "Version No. of Sanc. List")
                {
                    IncludeCaption = true;
                }
                column(IDOfAuditLog_SanctionDataProtocol; "ID of the audit log")
                {
                    IncludeCaption = true;
                }
                column(EntryNoOfSuspectEntries_SanctionDataProtocol; "Entry No. of suspect enties")
                {
                    IncludeCaption = true;
                }
                column(TypeOfSuspectedCase_SanctionDataProtocol; "Type of suspected case")
                {
                    IncludeCaption = true;
                }
                column(IDOfListEntry_SanctionDataProtocol; "ID of list entry")
                {
                    IncludeCaption = true;
                }
                column(PercenatgeValueOfMatch_SanctionDataProtocol; "Percentage value of matching")
                {
                    IncludeCaption = true;
                }
                column(RankOfListEntriesbyPct_SanctionDataProtocol; "Rank of List Entries by pct.")
                {
                    IncludeCaption = true;
                }
            }
        }

        requestpage
        {
            layout
            {
            }

            actions
            {
            }
        }

        labels
        {
            TitleCaption = 'Zerberus Sanction Check Log';
            PageCaption = 'Page {0} of {1}';
            C_HitInformationLbl = 'Information: Found hits';
        }

        local procedure GetDataItemsFilters() DataItemsFilterTxt: Text
        begin
            AddDataItemFilters(DataItemsFilterTxt, "Sanction Data Protocol");
        end;

        local procedure AddDataItemFilters(var CurrDataItemsFilterTxt: Text; "Record": Variant) FilterTxt: Text
        var
            RecordRef: RecordRef;
            SysEnv: DotNet Environment;
        begin
            if not Record.IsRecord then
                exit;
            RecordRef.GetTable(Record);
            FilterTxt := RecordRef.GetFilters;
            if FilterTxt <> '' then begin
                FilterTxt := RecordRef.Caption + ': ' + FilterTxt;
                if CurrDataItemsFilterTxt <> '' then
                    CurrDataItemsFilterTxt += SysEnv.NewLine;
                CurrDataItemsFilterTxt += FilterTxt;
            end;
        end;
        */
}
