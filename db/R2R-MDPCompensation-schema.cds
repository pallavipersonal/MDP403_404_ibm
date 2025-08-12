namespace R2R.MDPCompensation;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity MDPCompensationBonusAccruals : cuid {
    createdAt     : Timestamp  @cds.on.insert: $now;
    createdByUser : String;
    modifiedAt    : Timestamp  @cds.on.insert: $now  @cds.on.update: $now;
    lineNo        : Integer;
    compType      : String;
    trxType       : String;
    compYear      : String;
    company       : String;
    coCode        : String;
    glCurrency    : String;
    hrId          : String;
    localCurrency : String;
    amount        : String;
    pdate         : String;
}

entity MDPCompensationFinalAwards : cuid {
    createdAt     : Timestamp  @cds.on.insert: $now;
    createdByUser : String;
    modifiedAt    : Timestamp  @cds.on.insert: $now  @cds.on.update: $now;
    lineNo        : Integer;
    compType      : String;
    trxType       : String;
    compYear      : String;
    company       : String;
    coCode        : String;
    glCurrency    : String;
    hrId          : String;
    localCurrency : String;
    amount        : String;
    pdate         : String;
}

entity MDPCompensationProposal : cuid {
    @title: 'Mode type' mode_Type             : String(4);
    @title: 'Compensation Year' company_Year  : String(7);
    @title: 'Compensation Type' company_Type  : String(25);
    @title: 'Transaction Type' trx_Type       : String(15);
    @title: 'Company Code' company_Code       : String(5);
    @title: 'Company' company                 : String(25);
    @title: 'Created at' created_At           : String  @cds.on.insert: $now;
    @title: 'Created by user' created_By_User : String;
    @title: 'Line Number' line_No             : Integer;
    @title: 'Error Text' error_Text           : String(45);
    @title: 'HR ID' hr_Id                     : String(25);
    @title: 'Local Currency' local_Currency   : String(25);
    @title: 'Total Amount' total_Amount       : Decimal(23, 2);
    @title: 'Error Indicator' isError         : Boolean;
    @title: 'Base Percentage' base_Percent    : String(25);
    @title: 'Co Period' coPeriod              : String;
    @title: 'Cost Center' cost_Center         : String(11);
    @title: 'Profit Center' profit_Center     : String(11);
    @title: 'Debit/ Credit' DB_CR             : String(7);
    @title: 'Document ID' DOC_ID              : String(25);
    @title: 'Document Type' doc_Type          : String(3);
    //@title: 'GL Currency' gl_Currency         : String;
    @title: 'Granularity Key' granularity_Key : String;
    @title: 'Ledger Group' ledger_Group       : String(4);
    @title: 'Modified at' modified_At         : String  @cds.on.insert: $now  @cds.on.update: $now;
    @title: 'Reference Sequence' Ref_Seq      : String(4);
    @title: 'Sequence' Seq                    : String(4);
    @title: 'Y1 Account' Y1_Account           : String(7);
    @title: 'GL Account' gl_Account           : String(11);
    @title: 'Header Text' header_text         : String;
    @title: 'Posting Date' posting_date       : String(11);
    @title: 'Document Date' document_date     : String(11);
     @title: 'Compensation Year' vCompYear     : String(11);

}

entity MDPCompensationUSD : cuid {
    createdAt     : String  @cds.on.insert: $now;
    createdByUser : String;
    modifiedAt    : String  @cds.on.insert: $now  @cds.on.update: $now;
    GL_Doc_Type   : String;
    Ledger_Group  : String;
    YCOA_Account  : String;
    Y1_Account    : String;
    DB_CR         : String;
    lineNo        : Integer;
    coCode        : String;
    hrId          : String;
    localCurrency : String;
    TotalAmount   : String;
    Cost_Center   : String;
    modeType      : String;
    errorText     : String;
    pdate         : String;
}

entity MDPCompverifyHeader {
    key ID              : String;
        hId             : String;
        Mode_Type       : String;
        Header_Text     : String;
        Comp_Code       : String;
        Ledg_Grp        : String;
        Comp_Year       : String;
        Comp_Type       : String;
        Company         : String;
        Posting_Date    : String;
        Created_By_User : String;
        Created_At      : Timestamp;
        DOC_TYPE        : String;
        Amount_Db       : Decimal(23,2);
        Amount_Cr       : Decimal(23,2);
        Local_Currency  : String;
        item            : Composition of many MDPCompverifyLineitem
                              on item.ITEM_NUMBER = $self;
}

entity MDPCompverifyLineitem {
    key iId              : String;
        GL_Account       : String;
        DB_CR            : String;
        Local_Currency   : String;
        Total_Amount     : Decimal(23, 2);
        HR_ID            : String;
        Transaction_Type : String;
        Cost_Center      : String;
        Profit_Center    : String;
        TO_HEADER_HID    : String;
        Mode_Type        : String;
        DOC_TYPE         : String;
        Y1_Account       : String;
        Comp_Year        : String;
        ITEM_NUMBER      : Association to one MDPCompverifyHeader

}
