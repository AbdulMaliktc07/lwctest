public class demo{
        public static void updateaccount(){
          Account a = [SELECT Name,AnnualRevenue FROM account where Name ='Apple' Limit 1];
          a.AnnualRevenue = 7000000;
          update a;
        }
    public static void getaccount(){
        list <Account> account  = [Select name,AnnualRevenue FROM Account Where Annualrevenue>2500000];
        System.debug(account);
        for(account a:account){
            System.debug(a);
        }
    }
}