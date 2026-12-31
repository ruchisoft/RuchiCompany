<%@ Page Language="C#" MasterPageFile="~/MasterPageChild.master" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index" Title="Untitled Page" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>



<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<section id="hero">
<div class="hero-container">
      <div id="heroCarousel" data-bs-interval="5000" class="carousel slide carousel-fade" data-bs-ride="carousel">

        <ol class="carousel-indicators" id="hero-carousel-indicators"></ol>

        <div class="carousel-inner" role="listbox">

          <!-- Slide 1 -->
          <div class="carousel-item active" style="background-image: url(assets/img/slide/slide-1.jpg);">
            <div class="carousel-container">
              <div class="carousel-content">
                <h2 class="animate__animated animate__fadeInDown">Bringing Deep Technology to Maps, Location Intelligence & IoT</h2>
                <p class="animate__animated animate__fadeInUp">Revolutionary Location-based Products, Solutions & Services Built on Global Best Maps</p>
                <a href="#about" class="btn-get-started scrollto animate__animated animate__fadeInUp">Read More</a>
              </div>
            </div>
          </div>

          <!-- Slide 2 -->
          <div class="carousel-item" style="background-image: url(assets/img/slide/slide-2.jpg);">
            <div class="carousel-container">
              <div class="carousel-content">
                <h2 class="animate__animated animate__fadeInDown">Software Solutions For Everyone & Everything</h2>
                <p class="animate__animated animate__fadeInUp">Delivering Products & Solution With Future Driven Adoptive Design & Platform</p>
                <a href="#about" class="btn-get-started scrollto animate__animated animate__fadeInUp">Read More</a>
              </div>
            </div>
          </div>

          <!-- Slide 3 -->
          <div class="carousel-item" style="background-image: url(assets/img/slide/slide-3.jpg);">
            <div class="carousel-container">
              <div class="carousel-content">
                <h2 class="animate__animated animate__fadeInDown">The New Way to Reach Customer</h2>
                <p class="animate__animated animate__adeInUp">Next Generation Gadets Friendly Software to Reach Wider Customer Base and Give New Wings to Your Business</p>
                <a href="#about" class="btn-get-started scrollto animate__animated animate__fadeInUp">Read More</a>
              </div>
            </div>
          </div>

        </div>

        <a class="carousel-control-prev" href="#heroCarousel" role="button" data-bs-slide="prev">
          <span class="carousel-control-prev-icon ri-arrow-left-line" aria-hidden="true"></span>
        </a>

        <a class="carousel-control-next" href="#heroCarousel" role="button" data-bs-slide="next">
          <span class="carousel-control-next-icon ri-arrow-right-line" aria-hidden="true"></span>
        </a>

      </div>
    </div>
	</section>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
<head>
  <title>RuchiSoft –  IT Solutions Design & Delivery  | Software Development | Expert in Idea Prototyping | Business Process Out Sourcing </title>
<meta name="description" content="RuchiSoft is a offshore software development  firm specialized in application development and migration using latest technologies" />
<meta name="keywords" content="software development,offshore software development,website development, MVC tier architecture , Webservice , Ajax JQuery, Android, iOS,Mobile App"  />
                 
<meta name="copyright" content="RuchiSoft Consulting" />
<meta name="classification" content="Software Development Company,Outsourcing India, Development Company india, Idea Concept Prototyping, Software Development india, Offshore Outsourcing india, Offshore Software Website Development india, Mobile app development, Android and iOS" />

</head>
  <section id="" class="gray-bg ">
  <div class="container">
    <div class="row">
      <div class="col-md-12">
        <div class="call-to-action">
          <h1 class="title">For Software Design &amp; Development
       
          </h1>
       
          <a class="btn btn-white more" href="services.aspx"> Read more <i class="pl-10 bi bi-info"></i> </a>
         
          
          or <a href="contactus.aspx" class="btn btn-default contact">Contact us <i class="pl-10 bi bi-phone"></i></a> </div>
      </div>
    </div>
  </div>
</section>
    <!-- ======= About Section ======= -->
    <section id="about" class="about">
      <div class="container">
 <div class="section-title">
          <span>About Us</span>
          <h2>About Us</h2>
        </div>	  
<div class="row">
      <div class="col-md-12">
        <p class="lead text-justify">   RuchiSoft is one of the leading, fastest growing and professional managed Software Development company headquartered in New Delhi(Delhi NCR) India. 
                                        We ensure significant cost benefits, and aim at providing high quality, result-oriented, customized, and timely solutions tailored to meet exact needs of our esteemed clients.
        </p>
        <br/>
        <div class="row">
          <div class="col-md-6">
            <h2 class="title">We Provide - Adaptive Website</h2>
            <div class="row">
              <div class="col-md-6"> <img src="assets/img/section-image-2.png" alt="" class="img-fluid"> </div>
              <div class="col-md-6">
                <p class="text-justify">Adaptive Web design is the approach that suggests that design and development should respond to the user’s behavior and 
environment based on screen size, platform and orientation. </p>
              </div>
            </div>
            <p class="text-justify">A single website that adapts to any screen size so it's as easy to use on mobile as it is on tablet and desktop. 
The design instinctively adapts to the device it is being viewed on so it looks great on a mobile, tablet and desktop.

In other words, the website should have the technology to automatically respond to the user’s preferences.  </p>
            <!--                        <a href="page-about-3.php" class="btn btn-white">Learn More</a>-->
            <div class="space hidden-md hidden-lg"></div>
          </div>
          <div class="col-md-6">
           <div class="accordion" id="accordionExample">
  <div class="accordion-item">
    <h2 class="accordion-header" id="headingOne">
      <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
        Passinate of Java
      </button>
    </h2>
    <div id="collapseOne" class="accordion-collapse collapse show" aria-labelledby="headingOne" data-bs-parent="#accordionExample">
      <div class="accordion-body">
        In this modern world of technology, Java is one such technology that takes world by storm with its powerful features and functionalities. With the best practice of Java technologies, our team makes use of proven development methods to serve our clients with the superior quality Java development services that they are looking for. The team is more powered with J2EE,JSF,Hibernet,JAXWS and web securities.

      </div>
    </div>
  </div>
  <div class="accordion-item">
    <h2 class="accordion-header" id="headingTwo">
      <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
        <i class="bi bi-leaf"></i>Flavour of .Net </a>
      </button>
    </h2>
    <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
      <div class="accordion-body">
        Give an exclusive user experience of Microsoft Windows by utilizing all the features and functionalities of this framework to deliver highly advanced and wonderful quality applications. We deliver flexible and highly scalable applications to process a huge amount of data while making sure of quality and security. We have in-depth experience of Microsoft .NET technologies and have done custom development projects of our esteemed clients for their Portal, Website, Web App & Service development requirements. Our talented .NET teams have deep expertise in VB.NET, C#, C++, MS SQL and ASP.NET, and thus, offering marvelous applications for complex businesses with a wide range of services.

      </div>
    </div>
  </div>
  <div class="accordion-item">
    <h2 class="accordion-header" id="headingThree">
      <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
        Opensource Technology 
      </button>
    </h2>
    <div id="collapseThree" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#accordionExample">
      <div class="accordion-body">
       Get an software services build on opensource platform to best utilize return of investment. 
We have deep experience of developing PHP/MySQL applications based on the LAMP stack. 
Our developers have updated themselves with latest technologies to serve their clients with the latest technologies.
      </div>
    </div>
  </div>
</div>
          </div>
        </div>
        <br>
      </div>
    </div>
      </div>
    </section><!-- End About Section -->

    <!-- ======= Counts Section ======= -->
    <section id="counts" class="counts">
      <div class="container position-relative">
        <div class="call-to-action">
      <div class="row">
        <div class="col-md-8">
          <h1 class="title-w text-center">Supercharged &amp; Secured Websites</h1>
          <div class="title-w text-center">Accelerate business outcomes with our software and domain expertise </div>
        </div>
        <div class="col-md-4">
          <div class="text-center"> <a href="services.aspx" class="btn btn-default btn-lg">TRY It free</a> </div>
        </div>
      </div>
    </div>
      </div>
    </section><!-- End Counts Section -->

    <!-- ======= Services Section ======= -->
    <section id="services" class="services section-bg">
      <div class="container">
        <div class="section-title">
          <span>Services</span>
          <h2>Services</h2>
        </div>
        <div class="row">
          <div class="col-md-4">
            <div class="icon-box">
              <i class="bi bi-briefcase"></i>
              <h4><a href="#">Technology Integration</a></h4>
              <p style="text-align:justify;">We help to manage your business  effectively and cost efficient by automating  different activities. We ensure seamless integration of the software with your ERP, CRM, ECM and other business systems</p>
            <a href="services.aspx" class="btn-default btn">Read More</a>
			</div>
          </div>
          <div class="col-md-4">
            <div class="icon-box">
              <i class="bi bi-card-checklist"></i>
              <h4><a href="#">Websites and Portals</a></h4>
              <p style="text-align:justify;">RuchiSoft has been a leader in creating successful e-commerce websites and custom softwares with exceptional user-friendly features and 
                    its compatibility on major search engines</p>
                <a href="services.aspx" class="btn-default btn">Read More</a>
            </div>
          </div>
          <div class="col-md-4">
            <div class="icon-box">
              <i class="bi bi-bar-chart"></i>
              <h4><a href="#">Development Outsourcing</a></h4>
              <p style="text-align:justify;">Think of delivery not Activity. Outsource your activities from the initial planning stages to the final completed product. Our resources are eager to help clients to create software products within budget and time.</p>
            <a href="services.aspx" class="btn-default btn">Read More</a>
			</div>
          </div>

        </div>

      </div>
    </section>
    <!-- End Services Section -->

    <!-- ======= Portfolio Section ======= -->
    <section id="portfolio" class="portfolio">
      <div class="container">
        <div class="section-title">
          <span>Portfolio</span>
          <h2>Portfolio</h2>
          <p>Below are few works delivered by our designers & developers</p>
        </div>

        <div class="row">
          <div class="col-lg-12">
            <ul id="portfolio-flters">
              <li data-filter="*" class="filter-active">All</li>
              <li data-filter=".filter-app">App</li>
              <li data-filter=".filter-card">Printing & Media</li>
              <li data-filter=".filter-web">Web</li>
            </ul>
          </div>
        </div>

        <div class="row portfolio-container">

          <div class="col-lg-4 col-md-6 portfolio-item filter-app">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-1.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>TrackMe</h4>
                <p>Fleet Tracking</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-1.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="App 1"><i class="ri-add-fill"></i></a>
                  <a href="#" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

        <div class="col-lg-4 col-md-6 portfolio-item filter-web">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-5.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>Admin BS</h4>
                <p>Inventory Management</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-5.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Web 2"><i class="ri-add-fill"></i></a>
                  <a href="#" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

        <div class="col-lg-4 col-md-6 portfolio-item filter-app">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-3.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                 <h4>Frumina</h4>
                <p>Your Online Store</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-3.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="App 2"><i class="ri-add-fill"></i></a>
                  <a href="#" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

          <div class="col-lg-4 col-md-6 portfolio-item filter-web">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-4.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>Banding</h4>
                <p></p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-4.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Card 2"><i class="ri-add-fill"></i></a>
                  <a href="#" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>
        <div class="col-lg-4 col-md-6 portfolio-item filter-app">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-2.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                 <h4>Admin BS</h4>
                <p>Sales Management</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-2.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Web 3"><i class="ri-add-fill"></i></a>
                  <a href="portfolio-details.html" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>
          
		  <div class="col-lg-4 col-md-6 portfolio-item filter-card">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-7.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                 <h4>Banding</h4>
                <p></p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-7.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Card 1"><i class="ri-add-fill"></i></a>
                  <a href="portfolio-details.html" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

          <div class="col-lg-4 col-md-6 portfolio-item filter-web">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-6.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>Loop Cash</h4>
                <p>Offline Payment System</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-6.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="App 3"><i class="ri-add-fill"></i></a>
                  <a href="portfolio-details.html" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

          

          <div class="col-lg-4 col-md-6 portfolio-item filter-card">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-8.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>Card 3</h4>
                <p>Card</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-8.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Card 3"><i class="ri-add-fill"></i></a>
                  <a href="portfolio-details.html" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

          <div class="col-lg-4 col-md-6 portfolio-item filter-card">
            <div class="portfolio-wrap">
              <img src="assets/img/portfolio/portfolio-9.jpg" class="img-fluid" alt="">
              <div class="portfolio-info">
                <h4>Web 3</h4>
                <p>Web</p>
                <div class="portfolio-links">
                  <a href="assets/img/portfolio/portfolio-9.jpg" data-gallery="portfolioGallery" class="portfolio-lightbox" title="Web 3"><i class="ri-add-fill"></i></a>
                  <a href="portfolio-details.html" title="More Details"><i class="ri-links-fill"></i></a>
                </div>
              </div>
            </div>
          </div>

        </div>

      </div>
    </section><!-- End Portfolio Section -->

<!-- ======= Counts Section ======= -->
     <section id="testimonials" class="testimonials">
      <div class="container position-relative">
        <div class="call-to-action">
      <div class="row">
        <div class="col-md-8">
          <h1 class="title-w text-center">Get A Free Quote</h1>
          <div class="title-w text-center">Quick & Easy - With no Obligation </div>
        </div>
        <div class="col-md-4">
          <div class="text-center"> <a href="Quote.aspx" class="btn btn-default btn-lg">TRY It free</a> </div>
        </div>
      </div>
    </div>
      </div>
    </section><!-- End Counts Section -->


 <!-- ======= Testimonials Section ======= -->
    <section id="testimonials" class="clients">
      <div class="container position-relative">
	  <div class="section-title">
          <span>Our Clients</span>
          <h2>Our Clients</h2>
        </div>
		

        <div class="testimonials-slider swiper-container" data-aos="fade-up" data-aos-delay="100">
          <div class="swiper-wrapper">

            <div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C1.jpg" alt="" />
              </div>
            </div><!-- End testimonial item -->

            <div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C2.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->

            <div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C3.jpg" alt="" />
               
              </div>
            </div><!-- End testimonial item -->

            <div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C4.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->

            <div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C5.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->
			
<div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C6.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->
			<div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C7.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->
			<div class="swiper-slide">
              <div class="testimonial-item">
                <img src="assets/img/clients/C8.jpg" alt="" />
                
              </div>
            </div><!-- End testimonial item -->
          </div>
          <div class="swiper-pagination"></div>
        </div>

      </div>

    </section><!-- End Testimonials Section -->


  </asp:Content>

