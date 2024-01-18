tableextension 50015 HIStableextension50015 extends "Invt. Posting Buffer"
{
    // #1..25
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting


    //Unsupported feature: Code Modification on "UseInvtPostSetup(PROCEDURE 9)".

    //procedure UseInvtPostSetup();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    exit(
      "Account Type" in
      ["Account Type"::Inventory,
    #4..6
       "Account Type"::"Capacity Variance",
       "Account Type"::"Subcontracted Variance",
       "Account Type"::"Cap. Overhead Variance",
       // start zpe-001.SFR
       "Account Type"::"Mat. Overhead Variance",
       "Account Type"::"Sub. Overhead Variance",
       // stop zpe-001.SFR
       "Account Type"::"Mfg. Overhead Variance"]);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
      // start zpe-001.SFR
       "Account Type"::"Mat. Overhead Variance",
       "Account Type"::"Sub. Overhead Variance",
      // stop zpe-001.SFR
      // START KVS001.stw
      // "Account Type"::"Mfg. Overhead Variance"]);
       "Account Type"::"Mfg. Overhead Variance",
       "Account Type"::Consumption,
       "Account Type"::"Change Semifinished",
       "Account Type"::"Change Finished",
       "Account Type"::"Mfg. Overhead"]);
      // STOP KVS001.stw
    */
    //end;
}

