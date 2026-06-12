public class empId {

public static void getAllEmployees(){
        List<employees__c> emps = [SELECT id,Name From employees__c];
        for(employees__c e:emps){
            System.debug(e);
        }
    }
    
		public static void getAllAssets(){
        List<TalentAsset__c> asst = [SELECT id,Name From TalentAsset__c];
        for(TalentAsset__c a:asst){
            System.debug(a);
        }

}
}