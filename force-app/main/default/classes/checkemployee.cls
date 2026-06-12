public class checkemployee {
    @AuraEnabled(cacheable=true)
    public static boolean findEmployee(string empname){
        List <employees__c> emps = [SELECT name from employees__c where name=:empname];
            
        if(emps.isEmpty()){
            system.debug('Employee not found');
            return false;
                
        }else{
              system.debug('Employee found');
                  return true;
                  
            
        }
        
    }

}