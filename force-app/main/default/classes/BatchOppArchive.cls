//Update all Opportunities older than 2 years to “Archived”.
public with sharing class BatchOppArchive implements Database.Batchable<SObject> {
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator('Select Id,StageName From Opportunity Where CreatedDate < LAST_N_YEARS:2');
    }
    public void execute(Database.BatchableContext bc, List<SObject> scope){
        List<Opportunity> opp = (List<Opportunity>)scope;
        List<Opportunity> opptoupdate = new List<Opportunity>();
        for(Opportunity o : opp){
            o.StageName = 'Archived';
            opptoupdate.add(o);
        }
        if(!oppsToUpdate.isEmpty()){
            Database.update(opptoupdate,false);
        }
    }
    public void finish(Database.BatchableContext bc){

    }
}