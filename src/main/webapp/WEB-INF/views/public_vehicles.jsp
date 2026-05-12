<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.drivingschool.model.Vehicle" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Our Vehicles | DriveEdu Driving School</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-light: #F1F5F9; /* Slate-100 body background */
            --card-light: #FFFFFF; /* Pure white cards */
            --accent: #C5A039; /* Elegant warm gold */
            --accent-hover: #B48A2D;
            --text-main: #0F172A; /* Slate-900 high-contrast primary text */
            --text-muted: #475569; /* Slate-600 secondary helper text */
            --border: #E2E8F0; /* Border slate-200 */
            --success: #16A34A; /* Emerald green success */
            --danger: #DC2626; /* Crimson red danger */
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-main);
            min-height: 100vh;
            padding: 3rem 2rem;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 3rem;
        }

        .header h1 {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--text-main);
            letter-spacing: -0.025em;
        }

        .header h1 span {
            color: var(--accent);
        }

        .header p {
            color: var(--text-muted);
            font-size: 1.1rem;
            margin-top: 0.5rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Category Filters */
        .filters {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin-bottom: 3rem;
            flex-wrap: wrap;
        }

        .filter-btn {
            background-color: var(--card-light);
            color: var(--text-muted);
            border: 1px solid var(--border);
            padding: 0.75rem 1.5rem;
            border-radius: 9999px;
            font-weight: 600;
            font-size: 0.9rem;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .filter-btn:hover, .filter-btn.active {
            color: #FFFFFF;
            background-color: var(--accent);
            border-color: var(--accent);
        }

        /* Vehicles Grid */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 2rem;
        }

        .vehicle-card {
            background-color: var(--card-light);
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.04);
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .vehicle-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent);
            box-shadow: 0 10px 30px rgba(197, 160, 57, 0.08);
        }

        .image-placeholder {
            height: 200px;
            background: linear-gradient(135deg, #f8fafc, #e2e8f0);
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }

        .image-placeholder svg {
            width: 64px;
            height: 64px;
            color: rgba(15, 23, 42, 0.15);
        }

        .category-tag {
            position: absolute;
            top: 1rem;
            left: 1rem;
            background-color: var(--accent);
            color: #FFFFFF;
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 800;
            text-transform: uppercase;
        }

        .status-tag {
            position: absolute;
            top: 1rem;
            right: 1rem;
            padding: 0.25rem 0.75rem;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 800;
            text-transform: uppercase;
        }

        .status-tag.available {
            background-color: rgba(22, 163, 74, 0.08);
            color: var(--success);
            border: 1px solid rgba(22, 163, 74, 0.15);
        }

        .status-tag.unavailable {
            background-color: rgba(220, 38, 38, 0.08);
            color: var(--danger);
            border: 1px solid rgba(220, 38, 38, 0.15);
        }

        .info {
            padding: 1.5rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .title-block {
            margin-bottom: 1.25rem;
        }

        .title-block h3 {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-main);
        }

        .title-block p {
            font-size: 0.875rem;
            color: var(--text-muted);
            margin-top: 0.25rem;
        }

        .specs-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
            border-top: 1px solid var(--border);
            padding-top: 1.25rem;
        }

        .spec-item {
            display: flex;
            flex-direction: column;
        }

        .spec-label {
            font-size: 0.75rem;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .spec-value {
            font-size: 0.95rem;
            font-weight: 600;
            color: var(--text-main);
            margin-top: 0.15rem;
        }

        .back-nav {
            margin-top: 3rem;
            text-align: center;
        }

        .back-btn {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 600;
            transition: color 0.2s;
        }

        .back-btn:hover {
            color: var(--accent);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h1>Our Training <span>Fleet</span></h1>
        <p>Explore our premium range of modern, well-maintained vehicles categorized for all training requirements.</p>
    </div>

    <%
        List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
        String currentFilter = (String) request.getAttribute("categoryFilter");
        if (currentFilter == null) currentFilter = "All";
    %>

    <div class="filters">
        <a href="?category=All" class="filter-btn <%= "All".equals(currentFilter) ? "active" : "" %>">Show All</a>
        <a href="?category=Light" class="filter-btn <%= "Light".equals(currentFilter) ? "active" : "" %>">Light Vehicles</a>
        <a href="?category=Heavy" class="filter-btn <%= "Heavy".equals(currentFilter) ? "active" : "" %>">Heavy Vehicles</a>
        <a href="?category=Motorcycle" class="filter-btn <%= "Motorcycle".equals(currentFilter) ? "active" : "" %>">Motorcycles</a>
    </div>

    <div class="grid">
        <%
            if (vehicles != null) {
                boolean found = false;
                for (Vehicle v : vehicles) {
                    // Filter match logic
                    String category = v.getCategory();
                    if (category == null) category = "Light Vehicle";
                    
                    if ("Light".equalsIgnoreCase(currentFilter) && !category.toLowerCase().contains("light")) continue;
                    if ("Heavy".equalsIgnoreCase(currentFilter) && !category.toLowerCase().contains("heavy")) continue;
                    if ("Motorcycle".equalsIgnoreCase(currentFilter) && !category.toLowerCase().contains("motorcycle")) continue;

                    found = true;
                    boolean isAvail = "available".equalsIgnoreCase(v.getStatus());
        %>
        <div class="vehicle-card">
            <div class="image-placeholder">
                <span class="category-tag"><%= category %></span>
                <span class="status-tag <%= isAvail ? "available" : "unavailable" %>"><%= v.getStatus() %></span>
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="feather feather-truck">
                    <rect x="1" y="3" width="15" height="13"></rect>
                    <polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon>
                    <circle cx="5.5" cy="18.5" r="2.5"></circle>
                    <circle cx="18.5" cy="18.5" r="2.5"></circle>
                </svg>
            </div>
            <div class="info">
                <div class="title-block">
                    <h3><%= v.getMake() %> <%= v.getModel() %></h3>
                    <p>Registration No: <%= v.getRegistrationNo() %></p>
                </div>
                <div class="specs-grid">
                    <div class="spec-item">
                        <span class="spec-label">Year</span>
                        <span class="spec-value"><%= v.getYear() %></span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Transmission</span>
                        <span class="spec-value" style="text-transform: capitalize;"><%= v.getTransmissionType() %></span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Fuel Type</span>
                        <span class="spec-value" style="text-transform: capitalize;"><%= v.getFuelType() %></span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Seating Capacity</span>
                        <span class="spec-value"><%= v.getSeatingCapacity() %> Seats</span>
                    </div>
                </div>
            </div>
        </div>
        <%
                }
                if (!found) {
        %>
            <div style="grid-column: 1 / -1; text-align: center; padding: 3rem; color: var(--text-muted);">
                <p>No vehicles found matching the selected category.</p>
            </div>
        <%
                }
            }
        %>
    </div>

    <div class="back-nav">
        <a href="<%= request.getContextPath() %>/" class="back-btn">&larr; Return to Home Page</a>
    </div>
</div>

</body>
</html>
