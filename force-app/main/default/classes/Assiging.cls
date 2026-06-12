public class Assiging {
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
        
    TalentAsset__c ab=a[0];
      // To check if it is assigned or not 
    if(ab.isAssigned__c == true){
        system.debug('Asset already assigned');
        return;
    } 
    else {
        System.debug('Asset not assigned');
        
    }
      // check if its broken ir in services
    if (ab.Assetstatus__c=='Broken' ||  ab.Assetstatus__c=='service'){
        system.debug('Asset not assigable');
        return;
    }
    
    //Assign the asset to employee
    
    ab.employee__c=employeeId;
    ab.isAssigned__c=true;
    
    
    update ab;
    
    System.debug('The Asset' + ab.Name + 'is assigned to'  + b[0].Name);
    
    }
}