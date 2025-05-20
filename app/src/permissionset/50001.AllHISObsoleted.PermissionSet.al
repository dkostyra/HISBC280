permissionset 50001 HISAllHISObsoleted
{
    Assignable = true;
    Permissions =
        table HISFCHistDataAdd = X,
        tabledata HISFCHistDataAdd = RIMD,
        table HISJobForecastDetailLine = X,
        tabledata HISJobForecastDetailLine = RIMD,
        table HISJobForecastEntry = X,
        tabledata HISJobForecastEntry = RIMD;
}