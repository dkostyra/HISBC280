xmlport 50012 "HISEPLAN BOM"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;

    schema
    {
        textelement(Bom)
        {
            textelement(ExternalMainName)
            {
                textelement(ExternalGroupName)
                {
                    textelement("Part")
                    {
                        textelement(OtherProperties)
                        {
                            textelement(property)
                            {
                                textattribute(EplanPropertyDescriptor)
                                {
                                }
                                textattribute(UserPropertyName)
                                {
                                }
                                textattribute(PropertyType)
                                {
                                }
                                textattribute(EplanPropertyValue)
                                {
                                }
                            }
                        }
                        textelement(DTs)
                        {
                            textelement(DT)
                            {
                                textattribute(DeviceName)
                                {
                                }
                                textattribute(PartNumber)
                                {
                                }
                                textattribute(ErpNumber)
                                {
                                }
                                textattribute(amount2)
                                {
                                    XmlName = 'Amount';
                                }
                                textattribute(Length)
                                {
                                }
                                textattribute(devicename2)
                                {
                                    XmlName = 'DeviceName';
                                }
                            }
                        }
                    }
                    textelement(Group)
                    {
                        textattribute(amount)
                        {
                        }
                        textattribute(value2)
                        {
                            XmlName = 'value';
                        }
                        textattribute(value4)
                        {
                            XmlName = 'value';
                        }
                    }
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }
}

