
        $(document).ready(function() {

            $('#LeftConsul').click(function() {
            $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('Consultancy.aspx #ChildPage');
                return false;
            });

            $('#LeftSD').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('SoftwareDevelopement.aspx #ChildPage');
                return false;
            });
            
            $('#LeftWD').click(function() {
              $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('WebsiteDesign.aspx  #ChildPage');
                return false;
            });
            
            $('#LeftSeo').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('SearchEngine.aspx  #ChildPage');
                return false;
            });

            $('#LeftNH').click(function() {
              $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('Amc.aspx  #ChildPage');
                return false;
            });
            
             $('#LeftDO').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('Outsourcing.aspx  #ChildPage');
                return false;
            });
            
            //-----------Top Header Starts
              $('#AboutTop').click(function() {
             $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('AboutUs.aspx  #ChildPage');
                return false;
            });
              $('#ServiceTop').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('Services.aspx  #ChildPage');
                return false;
            });
              $('#TechTop').click(function() {
                $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('Technology.aspx  #ChildPage');
                return false;
            });
              $('#caseTop').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('CS-Frap.aspx  #ChildPage');
                return false;
            });
              $('#ContactTop').click(function() {
               $("#PageContent").html('Connecting to CMS...');
                $("#PageContent").load('load.htm');
                $('#PageContent').load('ContactUs.aspx  #ChildPage');
                return false;
            });
            
            
            //----------Top Header Ends 

        });

   