codeunit 50000 HISConvertEnum
{
    var
        NoConvertErr: Label 'No convert from %1 to %2', Comment = '%1 = From Enum or Option, %2 = to Enum or Option';

    internal procedure ConvertFromBudgetLineTypeToHIsForecastEntryType(BudgetLineType: Enum KVSPSAJobBudgetLineType): Enum HISForecastEntryType
    begin
        case BudgetLineType of
            Enum::KVSPSAJobBudgetLineType::Resource:
                exit(Enum::HISForecastEntryType::Resource);
            Enum::KVSPSAJobBudgetLineType::Item:
                exit(Enum::HISForecastEntryType::Item);
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                exit(Enum::HISForecastEntryType::GLAccount);
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                exit(Enum::HISForecastEntryType::GroupResource);
            else
                Error('NoConvertFrom %1 to %2', 'KVSPSAJobBudgetLineType', 'HISForecastEntryType');
        end;
    end;

    internal procedure ConvertFromPurchaseLineTypeToKVSPSAActType(PurchaseLineType: Enum "Purchase Line Type"): Enum KVSPSAActType
    begin
        // PurchlineLoc.Type::"G/L Account",          PurchlineLoc.Type::Resource);
        case PurchaseLineType of
            Enum::"Purchase Line Type"::"G/L Account":
                exit(Enum::KVSPSAActType::"G/L Account");
            Enum::"Purchase Line Type"::Item:
                exit(Enum::KVSPSAActType::Item);
            Enum::"Purchase Line Type"::Resource:
                exit(Enum::KVSPSAActType::Resource);
            else
                Error(NoConvertErr, 'Purchase Line Type"', 'KVSPSAActType');
        end;
    end;

    internal procedure ConvertFromPurchDocTypeToDocCAptDocTypeOption(PurchaseDoctyp: Enum "Purchase Document Type"): Integer
    var
        CDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship";
    begin
        case PurchaseDoctyp of
            Enum::"Purchase Document Type"::Quote:
                exit(CDCPurchaseLineRelationship."Document Type"::Quote);
            Enum::"Purchase Document Type"::Order:
                exit(CDCPurchaseLineRelationship."Document Type"::Order);
            Enum::"Purchase Document Type"::Invoice:
                exit(CDCPurchaseLineRelationship."Document Type"::Invoice);
            Enum::"Purchase Document Type"::"Credit Memo":
                exit(CDCPurchaseLineRelationship."Document Type"::"Credit Memo");
            Enum::"Purchase Document Type"::"Blanket Order":
                exit(CDCPurchaseLineRelationship."Document Type"::"Blanket Order");
            Enum::"Purchase Document Type"::"Return Order":
                exit(CDCPurchaseLineRelationship."Document Type"::"Return Order");
            else
                Error(NoConvertErr, 'Purchase Document Type"', 'DocCaptureDocType');
        end;
    end;

    internal procedure ConvertFromFALedgerEntryFAPostintTypeToGenJournalLineFAPostingType(FALedgerEntryFAPostingType: Enum "FA Ledger Entry FA Posting Type"): Enum "Gen. Journal Line FA Posting Type"
    begin
        case FALedgerEntryFAPostingType of
            Enum::"FA Ledger Entry FA Posting Type"::"Acquisition Cost":
                exit(Enum::"Gen. Journal Line FA Posting Type"::"Acquisition Cost");
            Enum::"FA Ledger Entry FA Posting Type"::Depreciation:
                exit(Enum::"Gen. Journal Line FA Posting Type"::Depreciation);
            Enum::"FA Ledger Entry FA Posting Type"::"Write-Down":
                exit(Enum::"Gen. Journal Line FA Posting Type"::"Write-Down");
            Enum::"FA Ledger Entry FA Posting Type"::Appreciation:
                exit(Enum::"Gen. Journal Line FA Posting Type"::Appreciation);
            Enum::"FA Ledger Entry FA Posting Type"::"Custom 1":
                exit(Enum::"Gen. Journal Line FA Posting Type"::"Custom 1");
            Enum::"FA Ledger Entry FA Posting Type"::"Custom 2":
                exit(Enum::"Gen. Journal Line FA Posting Type"::"Custom 2");
            Enum::"FA Ledger Entry FA Posting Type"::"Proceeds on Disposal",
            Enum::"FA Ledger Entry FA Posting Type"::"Salvage Value",
            Enum::"FA Ledger Entry FA Posting Type"::"Gain/Loss",
            Enum::"FA Ledger Entry FA Posting Type"::"Book Value on Disposal":
                exit(Enum::"Gen. Journal Line FA Posting Type"::Disposal);
        end;
        Error(NoConvertErr, 'FA Ledger Entry FA Posting Type', 'Gen. Journal Line FA Posting Type');
    end;
}