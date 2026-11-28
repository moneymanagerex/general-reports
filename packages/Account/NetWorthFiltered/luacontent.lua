local total_net_worth = 0

function handle_record(record)
    local acct_bal = tonumber(record:get("ACCOUNT_BAL")) or 0
    local stock_val = tonumber(record:get("STOCK_VAL")) or 0
    local conv_rate = tonumber(record:get("CONVRATE")) or 1
    
    local base_total = (acct_bal + stock_val) * conv_rate
    total_net_worth = total_net_worth + base_total
    
    record:set("AMOUNT", base_total)
end

function complete(result)
    result:set("TOTAL_NET_WORTH", total_net_worth)
end
