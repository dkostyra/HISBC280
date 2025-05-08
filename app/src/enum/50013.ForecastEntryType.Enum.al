enum 50013 HISForecastEntryType
{
    Caption = 'Forecast Entry Type';
    ObsoleteReason = 'REmoved';
    ObsoleteState = Pending;

    value(0;
    Resource) { Caption = 'Resource';
}
    value(1; Item) { Caption = 'Item'; }
    value(2; GLAccount) { Caption = 'G/L Account'; }
    value(3; GroupResource) { Caption = 'Group (Resource)'; }
    value(4; WorkPackage) { Caption = 'Work Package'; }
}