public class sendEmail {
    public static void sendEmailtoAdmin(){
        List<Messaging.singleEmailMessage> emails= new List<Messaging.singleEmailMessage>();
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        
        mail.setToAddresses(new string[]{'muzammilwork12@gmail.com'});
        
        mail.setsubject('This is a test email');
        
        mail.setplainTextBody('this is line one ' + '\n' + 'this is line two' );
        
        emails.add(mail);
        
        Messaging.sendEmail(emails);
    }

}