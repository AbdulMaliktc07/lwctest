public class NewAsset {
    public static void addNewAsset(string name, string status,string assetType){
        TalentAsset__c a = new TalentAsset__c();
        a.Name = name;
        a.Assetstatus__c = Status;
        a.AssetType__c = AssetType;
        insert a;
      
    }

}