query 50609 "CDC Qry Transaction Payment"
{
    Caption = 'CDC Qry Transaction Payment';
    QueryType = Normal;
    
    elements
    {
        dataitem(LSCTransactionHeader; "LSC Transaction Header")
        {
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
            column(ReceiptNo; "Receipt No.")
            {
            }
            column(NetAmount; "Net Amount")
            {
            }
            column(NCFOPT; "NCF OPT")
            {
            }
            column(NCFNosOPT; "NCF Nos. OPT")
            {
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}
