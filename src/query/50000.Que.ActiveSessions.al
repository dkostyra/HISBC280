query 50000 "HISActive Sessions"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS014  2019-09-27  dko/stw 802          created

    Caption = 'Active Sessions';

    elements
    {
        dataitem(Active_Session_Log; "Active Session Log")
        {
            DataItemTableFilter = Identation = CONST (1);
            column(Company_Code; "Company Code")
            {
            }
            column(Average_Avg_Limited_User; "Avg. Limited User")
            {
                Method = Average;
            }
            column(Average_Avg_Full_User; "Avg. Full User")
            {
                Method = Average;
            }
        }
    }
}

