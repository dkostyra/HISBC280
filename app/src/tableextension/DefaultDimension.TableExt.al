tableextension 50333 HISDefaultDimension extends "Default Dimension"
{
    keys
    {
        // HOER46-335: Workaround for lock timeouts in KVSPSADimensionManagement.DefaultDimensionsWithTimestampExists,
        // which reads with UPDLOCK filtered on "No." only. Remove once the PSA fix (PSA-4544, filter on "Table ID") is available.
        key(HISKey1; "No.") { }
    }
}
