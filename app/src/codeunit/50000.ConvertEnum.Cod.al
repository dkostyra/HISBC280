codeunit 50000 HISConvertEnum
{
    internal procedure ConvertFromBudgetLineTypeToHIsForecastEntryType(BudgetLineType: Enum KVSPSAJobBudgetLineType): Enum HISForecastEntryType
    begin
        case BudgetLineType of
            Enum::KVSPSAJobBudgetLineType::Resource:
                exit(Enum::HISForecastEntryType::Resource);
            Enum::KVSPSAJobBudgetLineType::Item:
                exit(Enum::HISForecastEntryType::Item);
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                exit(Enum::HISForecastEntryType::"G/L Account");
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                exit(Enum::HISForecastEntryType::"Group (Resource)");
        end;
        Error('NoConvertFrom%1 to %2', 'KVSPSAJobBudgetLineType', 'HISForecastEntryType');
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
        end;
    end;
}