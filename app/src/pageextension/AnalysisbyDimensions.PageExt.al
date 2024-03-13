pageextension 50095 "HISAnalysis by Dimensions" extends "Analysis by Dimensions"
{
    //Unsupported feature: Code Modification on "ValidateLineDimCode(PROCEDURE 19)".

    //procedure ValidateLineDimCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountCaption(AccountCaption,UnitCaption);

    if (UpperCase(LineDimCode) <> UpperCase(AccountCaption)) and
    #4..13
    end;
    LineDimOption := DimCodeToOption(LineDimCode);
    InternalDateFilter := AnalysisViewEntry.GetFilter("Posting Date");
    if (LineDimOption <> LineDimOption::Period) and (ColumnDimOption <> ColumnDimOption::Period) then begin
      DateFilter := InternalDateFilter;
      if StrPos(DateFilter,'&') > 1 then
        DateFilter := CopyStr(DateFilter,1,StrPos(DateFilter,'&') - 1);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16
    // HIS.DAKO++ del
    // IF (LineDimOption <> LineDimOption::Period) AND (ColumnDimOption <> ColumnDimOption::Period) THEN BEGIN
    //   DateFilter := InternalDateFilter;
    //   IF STRPOS(DateFilter,'&') > 1 THEN
    //     DateFilter := COPYSTR(DateFilter,1,STRPOS(DateFilter,'&') - 1);
    // END;
    // HIS.DAKO-- del
    */
    //end;

    //Unsupported feature: Code Modification on "ValidateColumnDimCode(PROCEDURE 20)".

    //procedure ValidateColumnDimCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetAccountCaption(AccountCaption,UnitCaption);

    if (UpperCase(ColumnDimCode) <> UpperCase(AccountCaption)) and
    #4..14
    ColumnDimOption := DimCodeToOption(ColumnDimCode);
    InternalDateFilter := AnalysisViewEntry.GetFilter("Posting Date");
    if (LineDimOption <> LineDimOption::Period) and (ColumnDimOption <> ColumnDimOption::Period) then begin
      DateFilter := InternalDateFilter;
      if StrPos(DateFilter,'&') > 1 then
        DateFilter := CopyStr(DateFilter,1,StrPos(DateFilter,'&') - 1);
    end else
      PeriodInitialized := false;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17
      // HIS.DAKO++ del
      //DateFilter := InternalDateFilter;
      //IF STRPOS(DateFilter,'&') > 1 THEN
      //  DateFilter := COPYSTR(DateFilter,1,STRPOS(DateFilter,'&') - 1);
      // HIS.DAKO-- del
    end else
      PeriodInitialized := false;
    */
    //end;
}
