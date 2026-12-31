<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Projetcs.ascx.cs" Inherits="User_Control_Projetcs" %>

<head>
   
     
     <script type="text/javascript" src="../SlideShow/jquery.min.js"></script>

<script type="text/javascript" src="../SlideShow/fadeslideshow.js"></script>

<script type="text/javascript">

    var mygallery2 = new fadeSlideShow({
        wrapperid: "fadeshow2", //ID of blank DIV on page to house Slideshow
        dimensions: [202, 170], //width/height of gallery in pixels. Should reflect dimensions of largest image
        imagearray: [
		["Image/PG_Layer 1.gif", "http://pragyanschool.com/Jobs.aspx", "_blank", "Web facility to school to put their views and information centralized."],
		["Image/VA_Layer 1.gif", "http://vardhmanauto.com", "_blank", "Piaggio , Leading manufacturer of 3-wheeled vehicles marketed by different agency."],
		["Image/VC_Layer 1.gif","http://vardhmancars.com","_blank","The site has given brand identity to its employee."],
		["Image/FRAP_Layer 1.gif", "#", "", "Complete B2B and hybrid B2C Web-based business management system."] //<--no trailing comma after very last image element!
	],
        // displaymode: { type: 'manual', pause: 2500, cycles: 0, wraparound: false },
        displaymode: { type: 'auto', pause: 2500, cycles: 0, wraparound: false },
        persist: false, //remember last viewed slide and recall within same session?
        fadeduration: 500, //transition duration (milliseconds)
        descreveal: "always"
       // togglerid: "fadeshow2toggler"
    })

</script>
</head>

<body>

<div id="Div1"   style="background-image: url(Image/footerbg.jpg);border-style: none; border-color: #336699;width:202px;height:20px; text-align:center; color: #FFFFFF; font-weight: bold;">Projects</div>
        
<div id="fadeshow2" 
        style="border-style: none solid solid solid; border-width: 1px; border-color: #336699;">fbgf</div>
</body>
