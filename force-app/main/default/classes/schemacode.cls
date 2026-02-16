public with sharing class schemacode {
    Schema.SObjectType obj = Schema.getGlobalDescribe().get('Account');
    Schema.DescribeSObjectResult objdescribe = obj.getDescribe();
    Map<String,Schema.SObjectField> fields = objdescribe.fields.getMap();
    for(String fieldname : fields.keySet()){
        system.debug('Field Name :' + fieldname);
        system.debug('Field Label :' + fields.get(fieldname).getDescribe().getLabel());
        system.debug('Field Type :' + fields.get(fieldname).getDescribe().getType());
    }
    Schema.DescribeFieldResult fieldDesc =
    Account.Industry.getDescribe();

    List<Schema.PicklistEntry> values =
        fieldDesc.getPicklistValues();

    for(Schema.PicklistEntry val : values){
        System.debug(val.getValue());
    }
}