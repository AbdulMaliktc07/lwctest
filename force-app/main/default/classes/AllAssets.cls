public class AllAssets {
    public static void getallEmployees(){
        List<Employees__c> emps = [SELECT Id, Name from Employees__c];
        for(Employees__c e:emps){
            System.debug(e);
            
        }
    }

}