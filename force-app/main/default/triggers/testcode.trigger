trigger testcode on SOBJECT (before insert,before update) {
    Map<String,List<Contact>> conmap = new Map<String,List<Contact>>();
    for(Contact c : trigger.new){
        conEmails.add(con.Email);
    }
    for(Contact c : [SELECT Id,Email,CreatedDate FROM Contact Where Email IN : conEmails]){
        if(!conmap.containskey(c.Email)){
            conmap.put(c.Email,new List<Contact>());
        }
        conmap.get(c.email).add(c);
    }
    