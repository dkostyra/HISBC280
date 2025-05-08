#pragma warning disable AL0432
permissionset 50001 HISAllHISObsoleted
{
    Assignable = true;
    Permissions = table HISFCHistDataAdd = X,
    tabledata HISFCHistDataAdd = RIMD,
    table HISJobForecastDetailLine = X,
    tabledata HISJobForecastDetailLine = RIMD,
    table HISJobForecastEntry = X,
    tabledata HISJobForecastEntry = RIMD;
}
#pragma warning restore AL0432