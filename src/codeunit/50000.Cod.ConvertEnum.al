codeunit 50000 HISConvertEnum
{
    trigger OnRun()
    begin

    end;

    internal procedure ConvertFromBudgetLineTypeToHIsForecastEntryType(BudgetLineType: Enum KVSPSAJobBudgetLineType): Enum HISForecastEntryType
    begin
        case budgetlinetype of
            Enum::KVSPSAJobBudgetLineType::Resource:
                exit(Enum::HISForecastEntryType::Resource);
            Enum::KVSPSAJobBudgetLineType::Item:
                exit(Enum::HISForecastEntryType::Item);
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                exit(Enum::HISForecastEntryType::"G/L Account");
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                exit(Enum::HISForecastEntryType::"Group (Resource)");
        end;
        error('NoConvertFrom%1 to %2', 'KVSPSAJobBudgetLineType', 'HISForecastEntryType');
    end;

    internal procedure ConvertFromPurchDocTypeToDocCAptDocTypeOption(PurchaseDoctyp: Enum "Purchase Document Type"): Integer
    var
        CDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship";
    begin
        case PurchaseDoctyp of
            enum::"Purchase Document Type"::Quote:
                exit(CDCPurchaseLineRelationship."Document Type"::Quote);
            enum::"Purchase Document Type"::Order:
                exit(CDCPurchaseLineRelationship."Document Type"::order);
            enum::"Purchase Document Type"::invoice:
                exit(CDCPurchaseLineRelationship."Document Type"::invoice);
            enum::"Purchase Document Type"::"Credit Memo":
                exit(CDCPurchaseLineRelationship."Document Type"::"Credit Memo");
            enum::"Purchase Document Type"::"Blanket Order":
                exit(CDCPurchaseLineRelationship."Document Type"::"Blanket Order");
            enum::"Purchase Document Type"::"Return Order":
                exit(CDCPurchaseLineRelationship."Document Type"::"Return Order");
        end;
    end;

}