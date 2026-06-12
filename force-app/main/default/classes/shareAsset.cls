public with sharing class shareAsset {
    
    @AuraEnabled(cacheable=true)
    public static List<talentasset__c> getAssetDetails(){
        List<talentasset__c> asst= [SELECT Name,Assetstatus__c,AssetType__c FROM talentasset__c];
        System.debug(asst);
        return asst;
    }
}