<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.drivingschool.service.VehicleService" %>
<%@ page import="com.drivingschool.model.Vehicle" %>
<%@ page import="java.util.List" %>
<%
    VehicleService indexVehService = new VehicleService();
    List<Vehicle> allIndexVehicles = null;
    int lightCount = 0;
    int heavyCount = 0;
    int motorcycleCount = 0;
    try {
        allIndexVehicles = indexVehService.listAll();
        if (allIndexVehicles != null) {
            for (Vehicle v : allIndexVehicles) {
                int capacity = v.getSeatingCapacity();
                String category = v.getCategory() != null ? v.getCategory().toLowerCase() : "";
                if (capacity == 1 || category.contains("motorcycle") || category.contains("bike")) {
                    motorcycleCount++;
                } else if (capacity > 1 && capacity < 10) {
                    lightCount++;
                } else if (capacity >= 10 || category.contains("heavy") || category.contains("truck")) {
                    heavyCount++;
                }
            }
        }
    } catch (Exception ex) {
        // Fallback to 0 if database is offline or not configured yet
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>DriveEdu – Driving School Management System</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3.0">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  <style>
      .vehicle-card-link {
          text-decoration: none;
          color: inherit;
          display: block;
      }
      .vehicle-card-link:hover .card-img {
          transform: scale(1.05);
      }
      .card-img-container {
          overflow: hidden;
          border-radius: 12px;
          margin-bottom: 1.25rem;
          height: 180px;
          position: relative;
      }
      .card-img {
          width: 100%;
          height: 100%;
          object-fit: cover;
          transition: transform 0.3s ease;
      }
  </style>
</head>
<body style="font-family: 'Plus Jakarta Sans', sans-serif;">

<!-- Navigation Bar -->
<nav style="display:flex; justify-content:space-between; align-items:center; padding:20px 40px; background:var(--white); border-bottom:1px solid var(--border); position:sticky; top:0; z-index:100;">
    <div style="font-family:'Plus Jakarta Sans',sans-serif; font-size:1.5rem; font-weight:800; color:var(--text-main);">
        <span style="color:var(--gold); font-size: 1.6rem;">&#9733;</span> DriveEdu
    </div>
    <div style="display:flex; gap:24px; align-items:center;">
        <a href="${pageContext.request.contextPath}/" style="color:var(--text-muted); text-decoration:none; font-weight:600; font-size:0.95rem; transition:color 0.2s;" onmouseover="this.style.color='var(--gold)'" onmouseout="this.style.color='var(--text-muted)'">Home</a>
        <a href="${pageContext.request.contextPath}/vehicles" style="color:var(--text-muted); text-decoration:none; font-weight:600; font-size:0.95rem; transition:color 0.2s;" onmouseover="this.style.color='var(--gold)'" onmouseout="this.style.color='var(--text-muted)'">Our Fleet</a>
        <a href="#contact" style="color:var(--text-muted); text-decoration:none; font-weight:600; font-size:0.95rem; transition:color 0.2s;" onmouseover="this.style.color='var(--gold)'" onmouseout="this.style.color='var(--text-muted)'">Contact Us</a>
        <a href="${pageContext.request.contextPath}/login" style="color:var(--text-muted); text-decoration:none; font-weight:600; font-size:0.95rem; transition:color 0.2s;" onmouseover="this.style.color='var(--gold)'" onmouseout="this.style.color='var(--text-muted)'">Login</a>
        <a href="${pageContext.request.contextPath}/register" class="btn btn-gold btn-sm" style="padding:8px 20px; font-weight:600; border-radius: 8px; color:#FFFFFF;">Sign Up</a>
    </div>
</nav>

<!-- Hero Section -->
<section class="landing-hero" style="
    min-height: calc(100vh - 80px);
    background: linear-gradient(to right, rgba(248, 250, 252, 0.97) 0%, rgba(248, 250, 252, 0.88) 60%, rgba(248, 250, 252, 0.4) 100%), url('https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=1920&q=80') center/cover no-repeat;
    justify-content: flex-start;
">
  <div class="hero-content" style="max-width: 1200px; margin: 0 auto; width: 100%; padding: 0 20px;">
    <span class="hero-badge" style="background: var(--gold-pale); color: var(--gold); border: 1px solid rgba(197, 160, 57, 0.3); font-weight: 700; border-radius: 9999px; padding: 6px 16px; font-size: 0.85rem; display: inline-block; margin-bottom: 1.5rem;">
        ★ PROFESSIONAL DRIVING EDUCATION
    </span>
    <h1 style="font-size: 3.5rem; font-weight: 800; line-height: 1.15; letter-spacing: -0.03em; color: var(--text-main);">Drive Your <span style="color: var(--gold);">Future</span><br>With Confidence</h1>
    <p style="font-size: 1.1rem; color: var(--text-muted); max-width: 600px; margin-top: 1.5rem; line-height: 1.6;">A complete digital management platform for driving schools — register students, schedule lessons, manage instructors and vehicles, all in one elegant system.</p>

    <div class="hero-cta" style="margin-top: 2rem; display: flex; gap: 1rem;">
      <a href="${pageContext.request.contextPath}/login" class="btn btn-primary" style="padding:14px 38px; font-size:1rem; font-weight:700; border-radius: 8px;">Login</a>
      <a href="${pageContext.request.contextPath}/register" class="btn btn-outline" style="padding:14px 38px; font-size:1rem; font-weight:700; border-radius: 8px;">Register as Student</a>
    </div>

    <!-- Hero Cards Aligned Professionally -->
    <div class="hero-cards" style="margin-top: 4rem; display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; width: 100%;">
      <div class="hero-card" style="background: rgba(255, 255, 255, 0.85); backdrop-filter: blur(16px); border: 1px solid var(--border); padding: 28px 24px; border-radius: 16px; transition: all 0.3s ease; box-shadow: var(--shadow-md);"
           onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
           onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='var(--shadow-md)';">
        <div class="hc-icon" style="color: var(--gold); font-size: 1.8rem; margin-bottom: 12px;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
        </div>
        <h4 style="font-weight: 700; font-size: 1.1rem; color: var(--text-main); margin-bottom: 8px;">Expert Instructors</h4>
        <p style="color: var(--text-muted); font-size: 0.9rem; line-height: 1.5;">Certified and experienced driving instructors for all license categories.</p>
      </div>
      <div class="hero-card" style="background: rgba(255, 255, 255, 0.85); backdrop-filter: blur(16px); border: 1px solid var(--border); padding: 28px 24px; border-radius: 16px; transition: all 0.3s ease; box-shadow: var(--shadow-md);"
           onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
           onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='var(--shadow-md)';">
        <div class="hc-icon" style="color: var(--gold); font-size: 1.8rem; margin-bottom: 12px;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
        </div>
        <h4 style="font-weight: 700; font-size: 1.1rem; color: var(--text-main); margin-bottom: 8px;">Easy Scheduling</h4>
        <p style="color: var(--text-muted); font-size: 0.9rem; line-height: 1.5;">Book and manage your driving lessons with a few clicks, anytime.</p>
      </div>
      <div class="hero-card" style="background: rgba(255, 255, 255, 0.85); backdrop-filter: blur(16px); border: 1px solid var(--border); padding: 28px 24px; border-radius: 16px; transition: all 0.3s ease; box-shadow: var(--shadow-md);"
           onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
           onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='var(--shadow-md)';">
        <div class="hc-icon" style="color: var(--gold); font-size: 1.8rem; margin-bottom: 12px;">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
        </div>
        <h4 style="font-weight: 700; font-size: 1.1rem; color: var(--text-main); margin-bottom: 8px;">All Categories</h4>
        <p style="color: var(--text-muted); font-size: 0.9rem; line-height: 1.5;">Courses available for A1, A, B, C, CE and D license categories.</p>
      </div>
    </div>
  </div>
</section>

<!-- Vehicles Categories Section -->
<section style="padding:80px 40px; background:var(--surface); color:var(--text-main);" id="vehicles">
    <div style="max-width:1200px; margin:0 auto;">
        <div style="text-align:center; margin-bottom:48px;">
            <h2 style="font-size:2.5rem; font-weight: 800; color:var(--text-main); margin-bottom:16px; letter-spacing: -0.02em;">Our Training Vehicles</h2>
            <p style="color:var(--text-muted); font-size:1.1rem; max-width:600px; margin:0 auto;">Train with our modern, well-maintained fleet tailored for all license categories. Click on a category card below to view matching vehicles in our system.</p>
        </div>
        
        <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(300px, 1fr)); gap:32px;">
            <!-- Light Vehicles -->
            <a href="${pageContext.request.contextPath}/vehicles?category=Light" class="vehicle-card-link">
                <div style="background:var(--white); border:1px solid var(--border); border-radius:16px; padding:32px; text-align:center; transition:all 0.3s ease; position:relative; overflow:hidden;"
                     onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
                     onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                    <span style="position:absolute; top:20px; left:20px; background:var(--gold-pale); border:1px solid rgba(197, 160, 57, 0.3); color:var(--gold); font-size:0.75rem; font-weight:800; padding:4px 12px; border-radius:9999px; text-transform:uppercase;">
                        <%= lightCount %> Active Fleet
                    </span>
                    <div class="card-img-container" style="border-radius:12px; height:180px; overflow:hidden; margin-top:20px; margin-bottom:20px;">
                        <img src="https://images.unsplash.com/photo-1549399542-7e3f8b79c341?auto=format&fit=crop&w=600&q=80" alt="Light Vehicle" class="card-img" style="width:100%; height:100%; object-fit:cover; transition:transform 0.3s ease;">
                    </div>
                    <h3 style="font-size:1.5rem; font-weight:700; margin-bottom:12px; color:var(--text-main);">Light Vehicles</h3>
                    <p style="color:var(--text-muted); font-size:0.95rem; line-height:1.6; margin-bottom:24px;">Perfect for your standard B-class license. Our fleet includes easy-to-drive hatchbacks and sedans equipped with dual controls for your safety.</p>
                    <div style="display:flex; flex-wrap:wrap; gap:8px; justify-content:center;">
                        <span class="badge" style="background:rgba(13, 148, 136, 0.1); color:#0D9488; font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">Capacity &gt; 1</span>
                        <span class="badge" style="background:var(--navy-mid); border:1px solid var(--border); color:var(--text-muted); font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">Dual Controls</span>
                    </div>
                </div>
            </a>
            
            <!-- Heavy Vehicles -->
            <a href="${pageContext.request.contextPath}/vehicles?category=Heavy" class="vehicle-card-link">
                <div style="background:var(--white); border:1px solid var(--border); border-radius:16px; padding:32px; text-align:center; transition:all 0.3s ease; position:relative; overflow:hidden;"
                     onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
                     onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                    <span style="position:absolute; top:20px; left:20px; background:var(--gold-pale); border:1px solid rgba(197, 160, 57, 0.3); color:var(--gold); font-size:0.75rem; font-weight:800; padding:4px 12px; border-radius:9999px; text-transform:uppercase;">
                        <%= heavyCount %> Active Fleet
                    </span>
                    <div class="card-img-container" style="border-radius:12px; height:180px; overflow:hidden; margin-top:20px; margin-bottom:20px;">
                        <img src="https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?auto=format&fit=crop&w=600&q=80" alt="Heavy Vehicle" class="card-img" style="width:100%; height:100%; object-fit:cover; transition:transform 0.3s ease;">
                    </div>
                    <h3 style="font-size:1.5rem; font-weight:700; margin-bottom:12px; color:var(--text-main);">Heavy Vehicles</h3>
                    <p style="color:var(--text-muted); font-size:0.95rem; line-height:1.6; margin-bottom:24px;">Advance your career with C and CE class training. Learn in our modern commercial trucks designed for professional driver education.</p>
                    <div style="display:flex; flex-wrap:wrap; gap:8px; justify-content:center;">
                        <span class="badge" style="background:rgba(217, 119, 6, 0.1); color:#D97706; font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">Capacity &ge; 10</span>
                        <span class="badge" style="background:var(--navy-mid); border:1px solid var(--border); color:var(--text-muted); font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">Rigid / Artic</span>
                    </div>
                </div>
            </a>
            
            <!-- Motorcycles -->
            <a href="${pageContext.request.contextPath}/vehicles?category=Motorcycle" class="vehicle-card-link">
                <div style="background:var(--white); border:1px solid var(--border); border-radius:16px; padding:32px; text-align:center; transition:all 0.3s ease; position:relative; overflow:hidden;"
                     onmouseover="this.style.transform='translateY(-6px)'; this.style.borderColor='var(--gold)'; this.style.boxShadow='0 10px 30px rgba(197,160,57,0.1)';" 
                     onmouseout="this.style.transform='none'; this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                    <span style="position:absolute; top:20px; left:20px; background:var(--gold-pale); border:1px solid rgba(197, 160, 57, 0.3); color:var(--gold); font-size:0.75rem; font-weight:800; padding:4px 12px; border-radius:9999px; text-transform:uppercase;">
                        <%= motorcycleCount %> Active Fleet
                    </span>
                    <div class="card-img-container" style="border-radius:12px; height:180px; overflow:hidden; margin-top:20px; margin-bottom:20px;">
                        <img src="https://images.unsplash.com/photo-1558981806-ec527fa84c39?auto=format&fit=crop&w=600&q=80" alt="Motorcycle" class="card-img" style="width:100%; height:100%; object-fit:cover; transition:transform 0.3s ease;">
                    </div>
                    <h3 style="font-size:1.5rem; font-weight:700; margin-bottom:12px; color:var(--text-main);">Motorcycles</h3>
                    <p style="color:var(--text-muted); font-size:0.95rem; line-height:1.6; margin-bottom:24px;">Get your A and A1 class license. We offer a range of bikes from scooters for beginners to heavy motorcycles for advanced riders.</p>
                    <div style="display:flex; flex-wrap:wrap; gap:8px; justify-content:center;">
                        <span class="badge" style="background:rgba(22, 163, 74, 0.1); color:#16A34A; font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">Capacity = 1</span>
                        <span class="badge" style="background:var(--navy-mid); border:1px solid var(--border); color:var(--text-muted); font-weight:700; padding:4px 12px; border-radius:9999px; font-size:0.75rem;">A1 / A Classes</span>
                    </div>
                </div>
            </a>
        </div>
    </div>
</section>

<!-- Premium Contact Footer with Form -->
<footer id="contact" style="background:var(--white); border-top:1px solid var(--border); padding:60px 40px; color:var(--text-main);">
    <div style="max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: 1fr 1.2fr; gap: 4rem; text-align: left;">
        
        <!-- Details Column -->
        <div>
            <h3 style="font-size: 2rem; font-weight: 800; color: var(--text-main); margin-bottom: 1.5rem; letter-spacing: -0.02em;">Contact Us</h3>
            <p style="color: var(--text-muted); font-size: 1rem; line-height: 1.6; margin-bottom: 2rem;">
                Have questions about our course structures, pricing schedules, or licensing classes? Feel free to drop us a message or give us a direct call.
            </p>
            
            <div style="display: flex; flex-direction: column; gap: 1rem;">
                <div style="display: flex; align-items: center; gap: 12px;">
                    <div style="background: var(--gold-pale); width: 44px; height: 44px; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--gold); border:1px solid rgba(197,160,57,0.2);">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path></svg>
                    </div>
                    <div>
                        <span style="font-size: 0.8rem; color: var(--text-muted); text-transform: uppercase; font-weight: 700; letter-spacing: 0.05em;">Phone Number</span>
                        <p style="font-weight: 700; color: var(--text-main); margin-top: 2px;">+94 11 234 5678</p>
                    </div>
                </div>
                
                <div style="display: flex; align-items: center; gap: 12px;">
                    <div style="background: var(--gold-pale); width: 44px; height: 44px; border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--gold); border:1px solid rgba(197,160,57,0.2);">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>
                    </div>
                    <div>
                        <span style="font-size: 0.8rem; color: var(--text-muted); text-transform: uppercase; font-weight: 700; letter-spacing: 0.05em;">Email Address</span>
                        <p style="font-weight: 700; color: var(--text-main); margin-top: 2px;">info@drivingschool.lk</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Form Column -->
        <div style="background: var(--navy-mid); border: 1px solid var(--border); padding: 32px; border-radius: 16px; box-shadow: var(--shadow-sm);">
            <h4 style="font-size: 1.25rem; font-weight: 700; margin-bottom: 1.5rem; color: var(--text-main);">Send us a message</h4>
            
            <% if ("sent".equals(request.getParameter("contactMsg"))) { %>
                <div class="alert alert-success" style="margin-bottom: 1.5rem;">
                    ✓ Your message has been sent successfully. Both instructors and admins have been notified!
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/contact" method="POST" style="display: flex; flex-direction: column; gap: 1.25rem;">
                <div style="display: flex; flex-direction: column; gap: 6px;">
                    <label for="phone" style="font-size: 0.85rem; font-weight: 600; color: var(--text-muted);">Contact Phone Number</label>
                    <input type="text" id="phone" name="phone" placeholder="e.g. 0771234567" required style="background: var(--white); border: 1px solid var(--border); padding: 12px; border-radius: 8px; color: var(--text-main); font-family: inherit; font-size: 0.95rem; outline: none; transition: border-color 0.2s;" onfocus="this.style.borderColor='var(--gold)'" onblur="this.style.borderColor='var(--border)'">
                </div>
                
                <div style="display: flex; flex-direction: column; gap: 6px;">
                    <label for="message" style="font-size: 0.85rem; font-weight: 600; color: var(--text-muted);">Your Message</label>
                    <textarea id="message" name="message" rows="4" placeholder="How can we help you today?" required style="background: var(--white); border: 1px solid var(--border); padding: 12px; border-radius: 8px; color: var(--text-main); font-family: inherit; font-size: 0.95rem; outline: none; transition: border-color 0.2s; resize: vertical;" onfocus="this.style.borderColor='var(--gold)'" onblur="this.style.borderColor='var(--border)'"></textarea>
                </div>
                
                <button type="submit" class="btn btn-gold" style="width: 100%; border: none; padding: 12px; font-weight: 700; border-radius: 8px; cursor: pointer; transition: background-color 0.2s; color:#FFFFFF;">
                    Send Message
                </button>
            </form>
        </div>
    </div>
    
    <div style="margin-top: 4rem; border-top: 1px solid var(--border); padding-top: 2rem; text-align: center; color: var(--text-muted); font-size: 0.85rem;">
        &copy; 2026 DriveEdu Driving School Management System. All rights reserved.
    </div>
</footer>

</body>
</html>
