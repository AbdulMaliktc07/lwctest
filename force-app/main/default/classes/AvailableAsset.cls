public class AvailableAsset {
    public static void GetAvailableAsset(){
        List <TalentAsset__c> a=[SELECT Id , Name, isAssigned__c,employee__c,AssetStatus__c from TalentAsset__c WHERE isAssigned__c = false and Assetstatus__c != 'Broken'];
        
            System.debug(a); 
    }
     public static void GetemployeeAsset(Id empid){
        List <TalentAsset__c> b=[SELECT Id , Name, isAssigned__c,employee__c,AssetStatus__c from TalentAsset__c WHERE employee__c =: empid];
        
            System.debug(b); 
     }
     public static void MarkAssetBroken(Id Assetid){
        List <TalentAsset__c> c=[SELECT Id , Name, isAssigned__c,employee__c,AssetStatus__c from TalentAsset__c WHERE Id =: Assetid];
     c[0].AssetStatus__c = 'Broken';
          update c[0];
     }
     public static void DeleteAsset(Id Assetid){
        List <TalentAsset__c> d=[SELECT Id , Name, isAssigned__c,employee__c,AssetStatus__c from TalentAsset__c WHERE Id =: Assetid];
     
           delete d;
     }
}