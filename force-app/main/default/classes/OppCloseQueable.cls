public with sharing class OppCloseQueable implements Queueable, Database.AllowsCallouts {
    List<Opportunity> opps = new List<Opportunity>();
    public OppCloseQueable(List<Opportunity> opps){
        this.opps = opps;
    }
    public void execute(QueueableContext bc) {

        Http h = new Http();
        for(Opportunity opp : opps){
            HttpRequest req = new HttpRequest();
            req.setEndpoint('callout:NamedCredential/xyz');
            req.setMethod('PUT');
            req.setHeader('Content-Type','application/json');
            Map<String,Object> payload = new Map<String,Object>();
            payload.put('id',opp.Id);
            payload.put('stage',opp.StageName);
            req.setBody(JSON.serialize(payload));
            HttpResponse res = h.send(req);
            if(res.getStatusCode() == 200){

            }

        }
    }
}