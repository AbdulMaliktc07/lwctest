public class assetapp {
    public static void addEmployees(){
        Employees__c a = new Employees__c();
        a.Name='person1';
        Insert a;
        
         Employees__c b = new Employees__c();
        b.Name='person2';
        Insert b;
        
         Employees__c c = new Employees__c();
        c.Name='person3';
        Insert c;
    }
    public static void addNewAsset(){
        talentasset__c a = new talentasset__c();
        a.Name = 'HP Pavilion';
        a.AssetStatus__c = 'new';
        a.AssetType__c = 'Laptop';
        Insert a;
    }
        
        public static void addNewEmployee(String Name){
             Employees__c a = new Employees__c();
            a.Name = Name;
            insert a;
        }
            
        }