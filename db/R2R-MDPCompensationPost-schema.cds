namespace R2R.MDPCompensation;

using {
    cuid,
    managed
} from '@sap/cds/common';

entity MDPCompPostingHeader {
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
        Status_Text     : String;
        Status_Code     : String;
        Identifier_Posting_Type : String;     
        item            : Composition of many MDPCompPostingLineitem
                              on item.ITEM_NUMBER = $self;
}

entity MDPCompPostingLineitem {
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
        ITEM_NUMBER      : Association to one MDPCompPostingHeader

}
