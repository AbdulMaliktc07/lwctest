public class callfromjson {
    
    public static List<object> getTodos(){
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://jsonplaceholder.typicode.com/todos');
        req.setMethod('GET');
        
        http ht = new Http();
        HttpResponse res=ht.send(req);
        
        if(res.getstatusCode()==200){
            system.debug('call was successful');
            
            List<object> todos=(List<object>)JSON.deserializeUntyped(res.getBody());
            System.debug(todos);
            
            return todos;
        }else{
            system.debug('Failed to call API');
            
            return new list<object>();
        }
            
           
        }
    }