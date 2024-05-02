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

    internal procedure ConvertFromPurchaseLineTypeToKVSPSAActType(PurchaseLineType: Enum "Purchase Line Type"): Enum KVSPSAActType
    begin
        // PurchlineLoc.Type::"G/L Account",          PurchlineLoc.Type::Resource);
        case PurchaseLineType of
            Enum::"Purchase Line Type"::"G/L Account":
                exit(enum::KVSPSAActType::"G/L Account");
            enum::"Purchase Line Type"::Item:
                exit(enum::KVSPSAActType::Item);
            enum::"Purchase Line Type"::Resource:
                exit(enum::KVSPSAActType::Resource);
            else
                Error(NoConvertErr, 'Purchase Line Type"', 'KVSPSAActType');
        end;
    end;
}