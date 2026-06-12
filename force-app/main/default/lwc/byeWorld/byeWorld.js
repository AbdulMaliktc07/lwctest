import { LightningElement } from 'lwc';
import getemployeeDetails from '@salesforce/apex/checkEmployee.getEmployee';
export default class ByeWorld extends LightningElement {
      employeeName="";
      exist=false;


      writeName=(e)=>{
         this.employeeName = e.target.value;
      }
         checkEmployeeExists=()=>{
            getemployeeDetails({EmployeeName:this.employeeName}).then(result=>{
                if(result){
                  this.exist = true;
                  }else{
                  this.exist = false;
              }
            })
         }
     
            
     

          asst=[]; 
            
     connectedCallback(){
        getAssetDetails().then(result =>{
              this.asst = result;
              console.log('All assets',result)
         }).catch(err =>{
            console.log('Error in calling assets', err);
         });

         getemployeeDetails().then(result =>{
              this.emps = result;
              console.log('All Employees',result)
         }).catch(err=>{
            console.log('Error in calling employees');
         });


     }



    }
