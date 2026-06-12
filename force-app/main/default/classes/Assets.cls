public class Assets {
    public static void getAllAssets(){
        list<talentasset__c> asst=[SELECT Id,Name from talentasset__c];
        for (talentasset__c a:asst){
            System.debug(a);
        }
    }
            
         public static void getAllEmployess(){
        list<employees__c> emp=[SELECT Id,Name from employees__c];
        for (employees__c e:emp){
            System.debug(e);
        }
    }

    public static void assignAsset(Id assetId,Id employeeId){
        List <TalentAsset__c> a=[SELECT Id , Name, isAssigned__c,employee__c from TalentAsset__c WHERE Id=:assetId];
        if(a.isEmpty()){
            System.debug('Asset not found');
        }else{
            System.debug('asset exists'); 
        }
            List <employees__c> b=[SELECT Id , Name from employees__c WHERE Id=:employeeId];
        if(b.isEmpty()){
            System.debug('employee not found');
        }else{
            System.debug('employee exists'); 
        }
        }
    

}