enum 50031 HISDescriptionChoice
{
    Caption = 'Update Description Choice';
    Extensible = true;

    value(0; No) { Caption = ' ', Locked = true; }
    value(1; KeepDescription) { Caption = 'Keep Description'; }
    value(2; OverwriteDescription) { Caption = 'Overwrite Description'; }
}