// JScript File


function ValidateContracts()
 {
    if (document.getElementById("ddlSolName").selectedIndex == 0)
    {
        alert("Please Select the Solution Name");
        document.getElementById("ddlSolName").focus();
        return false;
    }
    
    if (document.getElementById("txtDoDate").value == "")
    {
        alert("Please Select the Delivery Opinion Date");
        document.getElementById("txtDoDate").focus();
        return false;
    }
    
    
    if (document.getElementById("ddlDOMom").selectedIndex == 0)
    {
        alert("Please Select the Delivery Opinion MOM");
        document.getElementById("ddlDOMom").focus();
        return false;
    }
 
    if (document.getElementById("txtDOChair").value == "")
    {
        alert("Please Select the Delivery Opinion Chair");
        document.getElementById("txtDOChair").focus();
        return false;
    }
    
    
    if (document.getElementById("ddlCstAcceptance").selectedIndex == 0)
    {
        alert("Please Select the Customer Acceptance Status");
        document.getElementById("ddlCstAcceptance").focus();
        return false;
        
    }
    
    if (document.getElementById("ddlCstFnr").selectedIndex == 0)
    {
        alert("Please Select the Module");
        document.getElementById("ddlCstFnr").focus();
        return false;
    }
     if (document.getElementById("txtClientManager").value == "")
    {
        alert("Please Select the Client Manager");
        document.getElementById("txtClientManager").focus();
        return false;
    }
    
    if (document.getElementById("txtSummary").value == "")
    {
        alert("Summary can't be left blank");
        document.getElementById("txtSummary").focus();
        return false;
    }
    if(document.getElementById("ddlCstAcceptance").value==1 )
    {
          
        if (document.getElementById("ddlCstContract").selectedIndex == 0 )
        {
            alert("Plese Select the Contract");
            document.getElementById("ddlCstContract").focus();
            return false;
        }
        //return false;
    }
  
  }
  
  
    function hide()
        {
            document.getElementById("windowcontent").style.visibility="hidden";
            return true;
        }
        
        function hide1()
        {
            document.getElementById("clientMngr").style.visibility="hidden";
            return true;
        }
  
  
  
   
		   

		   

		    
	
