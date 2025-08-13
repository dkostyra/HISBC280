permissionset 50001 HISAllHISObsoleted
{
    Assignable = true;
    Permissions =
#pragma warning disable AL0432
        table HISFCHistDataAdd = X,
        tabledata HISFCHistDataAdd = RIMD,
        table HISJobForecastDetailLine = X,
        tabledata HISJobForecastDetailLine = RIMD,
        table HISJobForecastEntry = X,
        tabledata HISJobForecastEntry = RIMD,
        report "HISHBP PSA Job PSP" = X;
#pragma warning restore AL0432
}