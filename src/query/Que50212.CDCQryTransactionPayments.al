query 50612 CDCQryTransactionPayments
{
    Caption = 'CDCQryTransactionPayments';
    // QueryType = Normal;
    
    elements
    {
        dataitem(LSCTransactionHeader; "LSC Transaction Header")
        {
            DataItemTableFilter = "NCF Nos. OPT" = const('POS-FACT');
            column(StoreNo; "Store No.")
            {
            }
            column("Date"; "Date")
            {
            }
            column("Time"; "Time")
            {
            }
            column(POSTerminalNo; "POS Terminal No.")
            {
            }
            column(Receipt_No_;"Receipt No.")
            {
            }
            column(NCFNosOPT; "NCF Nos. OPT")
            {
            }
            column(NCFOPT; "NCF OPT")
            {
            }
            column(NetAmount; "Net Amount")
            {
            }
            column(Customer_No_;"Customer No.")
            {
            }
            dataitem(LSC_Trans__Payment_Entry;"LSC Trans. Payment Entry")
            {
                DataItemLink = "Store No." = LSCTransactionHeader."Store No.",
                               "POS Terminal No." = LSCTransactionHeader."POS Terminal No.",
                               "Receipt No." = LSCTransactionHeader."Receipt No.";

                column(Tender_Type;"Tender Type")
                {
                }
                dataitem(LSC_Tender_Type_Setup;"LSC Tender Type Setup")
                {
                    DataItemLink = "Code" = LSC_Trans__Payment_Entry."Tender Type";
                    column(Description;Description)
                    {
                    }
                }
            }
        }
    }
}
