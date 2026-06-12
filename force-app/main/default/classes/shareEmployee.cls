public class shareEmployee {
    @AuraEnabled(cacheable=true)
    public static list<employees__c> getemployeeDetails(){
    List<employees__c> emps= [SELECT Name FROM employees__c];
        system.debug(emps);
        return emps;

    }

}