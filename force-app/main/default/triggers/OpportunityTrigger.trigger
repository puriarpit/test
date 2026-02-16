trigger OpportunityTrigger on Opportunity (after insert,after update,after delete) {
    List<Account> acctoupdate = new List<Account>();
    Set<Id> accIds = new Set<Id>();
    if(Trigger.isInsert || Trigger.isUpdate){
        for(Opportunity opp : trigger.new){
            accIds.add(opp.AccountId);
            if(Trigger.isUpdate){
                if(opp.AccountId != Trigger.oldMap.get(opp.Id).AccountId){
                    accIds.add(Trigger.oldMap.get(opp.Id).AccountId);
                }
            }
        }
    }
    if(Trigger.isDelete){
        for(Opportunity opp : trigger.old){
            accIds.add(opp.AccountId);
        }
    }
    for(AggregateResult ar = SELECT AccountId, SUM(Amount) total FROM Opportunity Where StageName = 'Closed Won' AND AccountId IN : accIds){ 
        Account acc = new Account();
        acc.Id = (Id)ar.get('AccountId');
        acc.Total_Revenue__c = (Decimal)ar.get('total');
        acctoupdate.add(acc);
    }
    if(acctoupdate.size() > 0){
        update acctoupdate;
    }
}