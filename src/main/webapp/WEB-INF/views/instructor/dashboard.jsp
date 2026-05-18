<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("userId") == null || !"instructor".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Instructor Dashboard — DriveEdu</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3.0"/>
</head>
<body>
<div class="wrapper">
    <jsp:include page="../sidebar.jsp"/>
    <div class="main-content">
        <div class="topbar">
            <div class="topbar-left">
                <span class="topbar-title">
                    <svg class="nav-icon-svg" style="margin-right:6px;" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="9"></rect><rect x="14" y="3" width="7" height="5"></rect><rect x="14" y="12" width="7" height="9"></rect><rect x="3" y="16" width="7" height="5"></rect></svg>
                    Instructor Overview
                </span>
            </div>
            <div class="topbar-right">
                <div class="avatar-chip">
                    <div class="avatar">${instructor.fullName.charAt(0)}</div>
                    <span class="avatar-name">${instructor.fullName}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline btn-sm">Logout</a>
            </div>
        </div>

        <div class="page-body">
            <div class="page-header">
                <h2>Instructor Dashboard</h2>
                <p>Welcome back, ${instructor.fullName}. Here is your schedule and student progress overview.</p>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <!-- Stats Grid with Neon Accents -->
            <div class="stats-grid" style="margin-bottom: 24px;">
                <div class="stat-card" style="--accent:#C9A84C">
                    <span class="stat-icon" style="color:#C9A84C">
                        <svg class="nav-icon-svg" viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
                    </span>
                    <div class="stat-value">${totalCount}</div>
                    <div class="stat-label">Total Lessons</div>
                </div>
                <div class="stat-card" style="--accent:#3B82F6">
                    <span class="stat-icon" style="color:#3B82F6">
                        <svg class="nav-icon-svg" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                    </span>
                    <div class="stat-value">${upcomingCount}</div>
                    <div class="stat-label">Upcoming Lessons</div>
                </div>
                <div class="stat-card" style="--accent:#22C55E">
                    <span class="stat-icon" style="color:#22C55E">
                        <svg class="nav-icon-svg" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"></polyline></svg>
                    </span>
                    <div class="stat-value">${completedCount}</div>
                    <div class="stat-label">Completed Lessons</div>
                </div>
            </div>

            <!-- Instructor Profile details Card -->
            <div class="card" style="margin-bottom: 24px; background: rgba(255,255,255,0.01); border: 1px solid var(--border);">
                <div class="card-header" style="background: var(--navy);">
                    <h3 style="margin: 0; color: var(--gold-light); display: flex; align-items: center; gap: 8px;">
                        <svg class="nav-icon-svg" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                        My Instructor Profile
                    </h3>
                </div>
                <div class="card-body" style="padding: 24px;">
                    <!-- Grid Layout for Profile Info -->
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 16px;">
                        <div style="background: rgba(255,255,255,0.02); padding: 14px 18px; border-radius: 10px; border: 1px solid var(--border); transition: border-color 0.2s, box-shadow 0.2s;" onmouseover="this.style.borderColor='var(--gold)'; this.style.boxShadow='0 0 10px rgba(201,168,76,0.1)';" onmouseout="this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                            <span style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; display: block; margin-bottom: 6px; letter-spacing: 0.05em;">Full Name</span>
                            <span style="font-size: 1.05rem; color: var(--text-main); font-weight: 600;">${instructor.fullName}</span>
                        </div>
                        <div style="background: rgba(255,255,255,0.02); padding: 14px 18px; border-radius: 10px; border: 1px solid var(--border); transition: border-color 0.2s, box-shadow 0.2s;" onmouseover="this.style.borderColor='var(--gold)'; this.style.boxShadow='0 0 10px rgba(201,168,76,0.1)';" onmouseout="this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                            <span style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; display: block; margin-bottom: 6px; letter-spacing: 0.05em;">License No</span>
                            <span style="font-size: 1.05rem; color: var(--text-main); font-weight: 600;">${instructor.licenseNo}</span>
                        </div>
                        <div style="background: rgba(255,255,255,0.02); padding: 14px 18px; border-radius: 10px; border: 1px solid var(--border); transition: border-color 0.2s, box-shadow 0.2s;" onmouseover="this.style.borderColor='var(--gold)'; this.style.boxShadow='0 0 10px rgba(201,168,76,0.1)';" onmouseout="this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                            <span style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; display: block; margin-bottom: 6px; letter-spacing: 0.05em;">Phone</span>
                            <span style="font-size: 1.05rem; color: var(--text-main); font-weight: 600;">${instructor.phone}</span>
                        </div>
                        <div style="background: rgba(255,255,255,0.02); padding: 14px 18px; border-radius: 10px; border: 1px solid var(--border); transition: border-color 0.2s, box-shadow 0.2s;" onmouseover="this.style.borderColor='var(--gold)'; this.style.boxShadow='0 0 10px rgba(201,168,76,0.1)';" onmouseout="this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                            <span style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; display: block; margin-bottom: 6px; letter-spacing: 0.05em;">Specialization</span>
                            <span style="font-size: 1.05rem; color: var(--text-main); font-weight: 600;">${instructor.specialization}</span>
                        </div>
                        <div style="background: rgba(255,255,255,0.02); padding: 14px 18px; border-radius: 10px; border: 1px solid var(--border); transition: border-color 0.2s, box-shadow 0.2s;" onmouseover="this.style.borderColor='var(--gold)'; this.style.boxShadow='0 0 10px rgba(201,168,76,0.1)';" onmouseout="this.style.borderColor='var(--border)'; this.style.boxShadow='none';">
                            <span style="font-size: 0.75rem; color: var(--text-muted); text-transform: uppercase; font-weight: 600; display: block; margin-bottom: 6px; letter-spacing: 0.05em;">Experience</span>
                            <span style="font-size: 1.05rem; color: var(--text-main); font-weight: 600;">${instructor.experienceYears} Years</span>
                        </div>
                    </div>

                    <!-- Assigned Grid for Students & Vehicles side-by-side -->
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px; margin-top: 24px;">
                        <!-- Assigned Students Card -->
                        <div class="card" style="background: rgba(255,255,255,0.01); border: 1px solid var(--border); border-radius: 12px; overflow: hidden;">
                            <div class="card-header" style="background: var(--navy); border-bottom: 1px solid var(--border); padding: 12px 16px;">
                                <h3 style="margin: 0; font-size: 0.9rem; color: var(--gold-light); display: flex; align-items: center; gap: 8px;">
                                    <svg class="nav-icon-svg" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                                    Assigned Students (Click to Manage Progress)
                                </h3>
                            </div>
                            <div class="card-body" style="padding: 16px;">
                                <c:choose>
                                    <c:when test="${not empty assignedStudents}">
                                        <ul style="margin: 0; padding: 0; list-style: none;">
                                            <c:forEach var="stu" items="${assignedStudents}">
                                                <li style="margin-bottom: 10px; display: flex; align-items: center; justify-content: space-between; border-bottom: 1px dashed rgba(255,255,255,0.05); padding-bottom: 8px;">
                                                    <a href="${pageContext.request.contextPath}/instructor/dashboard?studentId=${stu.studentId}" 
                                                       style="color: var(--gold); text-decoration: none; font-weight: 600; font-size: 0.95rem; transition: color 0.15s;"
                                                       onmouseover="this.style.color='var(--gold-light)'" onmouseout="this.style.color='var(--gold)'">
                                                        ${stu.fullName}
                                                    </a>
                                                    <span class="badge badge-info" style="font-size: 0.75rem; padding: 4px 8px; border-radius: 6px;">${stu.licenseType}</span>
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </c:when>
                                    <c:otherwise>
                                        <p style="color: var(--text-muted); font-style: italic; margin: 0; text-align: center; padding: 16px;">No students assigned yet</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <!-- Assigned Vehicles Card -->
                        <div class="card" style="background: rgba(255,255,255,0.01); border: 1px solid var(--border); border-radius: 12px; overflow: hidden;">
                            <div class="card-header" style="background: var(--navy); border-bottom: 1px solid var(--border); padding: 12px 16px;">
                                <h3 style="margin: 0; font-size: 0.9rem; color: var(--gold-light); display: flex; align-items: center; gap: 8px;">
                                    <svg class="nav-icon-svg" viewBox="0 0 24 24"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg>
                                    Assigned Vehicles
                                </h3>
                            </div>
                            <div class="card-body" style="padding: 16px;">
                                <c:choose>
                                    <c:when test="${not empty assignedVehicles}">
                                        <ul style="margin: 0; padding: 0; list-style: none;">
                                            <c:forEach var="veh" items="${assignedVehicles}">
                                                <li style="margin-bottom: 10px; display: flex; align-items: center; gap: 10px; border-bottom: 1px dashed rgba(255,255,255,0.05); padding-bottom: 8px; color: var(--text-main); font-weight: 500; font-size: 0.95rem;">
                                                    <svg class="nav-icon-svg" style="width:14px;height:14px;margin-right:6px;" viewBox="0 0 24 24"><rect x="1" y="3" width="15" height="13"></rect><polygon points="16 8 20 8 23 11 23 16 16 16 16 8"></polygon><circle cx="5.5" cy="18.5" r="2.5"></circle><circle cx="18.5" cy="18.5" r="2.5"></circle></svg> ${veh}
                                                </li>
                                            </c:forEach>
                                        </ul>
                                    </c:when>
                                    <c:otherwise>
                                        <p style="color: var(--text-muted); font-style: italic; margin: 0; text-align: center; padding: 16px;">No vehicles assigned yet</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        <c:if test="${not empty selectedStudent}">
            <!-- Student Progress Section -->
            <div class="form-card" style="margin-bottom:1.5rem; border: 1px solid var(--gold);">
                <div style="display:flex; justify-content:space-between; align-items:center; border-bottom:1px solid var(--border); padding-bottom:12px; margin-bottom:16px;">
                    <h3 style="font-family:'Playfair Display',serif; color:var(--gold); margin:0;">Progress Tracker for ${selectedStudent.fullName}</h3>
                    <a href="${pageContext.request.contextPath}/instructor/dashboard" class="btn btn-outline btn-sm">Close Tracker</a>
                </div>
                
                <div style="display:grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <!-- Create / Edit Form -->
                    <div style="background:rgba(255,255,255,0.03); padding:16px; border-radius:8px; border:1px solid var(--border);">
                        <h4 style="margin:0 0 16px 0; color:var(--text-main); font-family:'Playfair Display',serif;">
                            ${empty editProgress ? 'Add New Progress Record' : 'Edit Progress Record'}
                        </h4>
                        <form action="${pageContext.request.contextPath}/instructor/dashboard" method="post">
                            <input type="hidden" name="action" value="${empty editProgress ? 'createProgress' : 'updateProgress'}"/>
                            <input type="hidden" name="studentId" value="${selectedStudent.studentId}"/>
                            <c:if test="${not empty editProgress}">
                                <input type="hidden" name="progressId" value="${editProgress.progressId}"/>
                            </c:if>
                            
                            <div class="form-group" style="margin-bottom:12px;">
                                <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Training Topic / Skill *</label>
                                <input type="text" name="topic" value="${editProgress.topic}" class="form-control" required placeholder="e.g. Reverse parking, Clutch control, Lane changing"/>
                            </div>
                            
                            <div class="form-group" style="margin-bottom:12px;">
                                <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Achievement Level</label>
                                <select name="achievement" class="form-control">
                                    <option value="Excellent" ${editProgress.achievement eq 'Excellent' ? 'selected' : ''}>Excellent</option>
                                    <option value="Satisfactory" ${editProgress.achievement eq 'Satisfactory' ? 'selected' : ''}>Satisfactory</option>
                                    <option value="Needs Improvement" ${editProgress.achievement eq 'Needs Improvement' ? 'selected' : ''}>Needs Improvement</option>
                                </select>
                            </div>
                            
                            <div class="form-group" style="margin-bottom:16px;">
                                <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Remarks / Comments</label>
                                <textarea name="comments" class="form-control" rows="3" placeholder="Describe the student's execution, mistakes, or key strengths..." required style="resize:vertical; min-height:80px;">${editProgress.comments}</textarea>
                            </div>
                            
                            <div style="display:flex; gap:10px;">
                                 <button type="submit" class="btn btn-gold btn-sm">
                                     <c:choose>
                                         <c:when test="${empty editProgress}">
                                             <svg class="nav-icon-svg" style="width:12px;height:12px;margin-right:4px;" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg> Add Record
                                         </c:when>
                                         <c:otherwise>
                                             <svg class="nav-icon-svg" style="width:12px;height:12px;margin-right:4px;" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg> Save Changes
                                         </c:otherwise>
                                     </c:choose>
                                 </button>
                                <c:if test="${not empty editProgress}">
                                    <a href="${pageContext.request.contextPath}/instructor/dashboard?studentId=${selectedStudent.studentId}" class="btn btn-outline btn-sm">Cancel Edit</a>
                                </c:if>
                            </div>
                        </form>
                    </div>

                    <!-- Progress History List -->
                    <div>
                        <h4 style="margin:0 0 16px 0; color:var(--text-main); font-family:'Playfair Display',serif;">Progress Records History</h4>
                        <div class="table-wrapper" style="max-height: 320px; overflow-y: auto;">
                            <table style="width:100%; border-collapse:collapse;">
                                <thead>
                                    <tr>
                                        <th>Skill Topic</th>
                                        <th>Level</th>
                                        <th>Comments</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty studentProgressList}">
                                            <tr>
                                                <td colspan="4" style="text-align:center; padding:30px; color:var(--text-muted); font-style:italic;">
                                                    No progress entries registered yet.
                                                </td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="p" items="${studentProgressList}">
                                                <tr>
                                                    <td><strong>${p.topic}</strong></td>
                                                    <td>
                                                        <span class="badge ${p.achievement eq 'Excellent' ? 'badge-success' : p.achievement eq 'Satisfactory' ? 'badge-info' : 'badge-danger'}">
                                                            ${p.achievement}
                                                        </span>
                                                    </td>
                                                    <td style="font-size:0.85rem; color:var(--text-muted);">${p.comments}</td>
                                                    <td>
                                                        <div style="display:flex; gap:6px;">
                                                            <a href="${pageContext.request.contextPath}/instructor/dashboard?studentId=${selectedStudent.studentId}&editProgressId=${p.progressId}" class="btn btn-outline btn-sm" style="padding: 2px 6px;" title="Edit">
                                                                <svg class="nav-icon-svg" style="width:12px;height:12px;" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                                                            </a>
                                                            <form action="${pageContext.request.contextPath}/instructor/dashboard" method="post" style="display:inline;" onsubmit="return confirm('Delete this progress record?');">
                                                                <input type="hidden" name="action" value="deleteProgress"/>
                                                                <input type="hidden" name="progressId" value="${p.progressId}"/>
                                                                <input type="hidden" name="studentId" value="${selectedStudent.studentId}"/>
                                                                <button type="submit" class="btn btn-danger btn-sm" style="padding: 2px 6px;" title="Delete">
                                                                    <svg class="nav-icon-svg" style="width:12px;height:12px;stroke:#fff;" viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                                                                </button>
                                                            </form>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- My Lessons Schedule CRUD Card -->
        <div class="table-card" style="margin-top:24px;">
            <div style="padding:1rem 1.25rem .5rem;display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid var(--border);margin-bottom:16px;">
                <h3 style="font-family:'Playfair Display',serif;color:var(--gold);margin:0">Lesson Slots &amp; Schedules Management</h3>
            </div>

            <!-- Schedule Form -->
            <div style="padding: 16px; margin: 16px; background: rgba(255,255,255,0.02); border: 1px solid var(--border); border-radius: 12px;">
                <h4 style="margin:0 0 16px 0; color:var(--gold-light); font-family:'Playfair Display',serif;">
                    ${empty editSchedule ? 'Schedule a New Driving Lesson' : 'Edit Lesson Schedule Details'}
                </h4>
                <form action="${pageContext.request.contextPath}/instructor/dashboard" method="post">
                    <input type="hidden" name="action" value="${empty editSchedule ? 'createSchedule' : 'updateSchedule'}"/>
                    <c:if test="${not empty editSchedule}">
                        <input type="hidden" name="scheduleId" value="${editSchedule.scheduleId}"/>
                    </c:if>
                    
                    <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap:16px; margin-bottom:16px;">
                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Select Student Enrollment *</label>
                            <select name="enrollmentId" class="form-control" required>
                                <c:forEach var="en" items="${allEnrollments}">
                                    <option value="${en.enrollmentId}" ${editSchedule.enrollmentId == en.enrollmentId ? 'selected' : ''}>
                                        ${en.studentName} - ${en.courseName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Select Assigned Vehicle *</label>
                            <select name="vehicleId" class="form-control" required>
                                <c:forEach var="v" items="${allVehicles}">
                                    <option value="${v.vehicleId}" ${editSchedule.vehicleId == v.vehicleId ? 'selected' : ''}>
                                        ${v.make} ${v.model} (${v.registrationNo})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Lesson Date *</label>
                            <input type="date" name="lessonDate" class="form-control" required value="${editSchedule.lessonDate}"/>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Time Slot *</label>
                            <select name="timeSlot" class="form-control" required>
                                <option value="08:00 - 09:00" ${editSchedule.timeSlot eq '08:00 - 09:00' ? 'selected' : ''}>08:00 - 09:00</option>
                                <option value="09:00 - 10:00" ${editSchedule.timeSlot eq '09:00 - 10:00' ? 'selected' : ''}>09:00 - 10:00</option>
                                <option value="10:00 - 11:00" ${editSchedule.timeSlot eq '10:00 - 11:00' ? 'selected' : ''}>10:00 - 11:00</option>
                                <option value="11:00 - 12:00" ${editSchedule.timeSlot eq '11:00 - 12:00' ? 'selected' : ''}>11:00 - 12:00</option>
                                <option value="13:00 - 14:00" ${editSchedule.timeSlot eq '13:00 - 14:00' ? 'selected' : ''}>13:00 - 14:00</option>
                                <option value="14:00 - 15:00" ${editSchedule.timeSlot eq '14:00 - 15:00' ? 'selected' : ''}>14:00 - 15:00</option>
                                <option value="15:00 - 16:00" ${editSchedule.timeSlot eq '15:00 - 16:00' ? 'selected' : ''}>15:00 - 16:00</option>
                                <option value="16:00 - 17:00" ${editSchedule.timeSlot eq '16:00 - 17:00' ? 'selected' : ''}>16:00 - 17:00</option>
                            </select>
                        </div>
                    </div>

                    <div style="display:grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap:16px; margin-bottom:16px;">
                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Lesson Type *</label>
                            <select name="lessonType" class="form-control" required>
                                <option value="practical" ${editSchedule.lessonType eq 'practical' ? 'selected' : ''}>Practical Driving</option>
                                <option value="theory" ${editSchedule.lessonType eq 'theory' ? 'selected' : ''}>Theory Class</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Duration (Minutes)</label>
                            <input type="number" name="durationMinutes" class="form-control" value="${empty editSchedule ? 60 : editSchedule.durationMinutes}" min="15" max="240"/>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Status *</label>
                            <select name="status" class="form-control" required>
                                <option value="scheduled" ${editSchedule.status eq 'scheduled' ? 'selected' : ''}>Scheduled</option>
                                <option value="completed" ${editSchedule.status eq 'completed' ? 'selected' : ''}>Completed</option>
                                <option value="cancelled" ${editSchedule.status eq 'cancelled' ? 'selected' : ''}>Cancelled</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label style="color:var(--text-muted); font-size:0.85rem; font-weight:500; display:block; margin-bottom:4px;">Notes / Special Focus</label>
                            <input type="text" name="notes" class="form-control" value="${editSchedule.notes}" placeholder="e.g. Focus on reverse parking"/>
                        </div>
                    </div>

                    <div style="display:flex; gap:10px;">
                        <button type="submit" class="btn btn-gold btn-sm">
                            <c:choose>
                                <c:when test="${empty editSchedule}">
                                    <svg class="nav-icon-svg" style="width:12px;height:12px;margin-right:4px;" viewBox="0 0 24 24"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg> Schedule Lesson Slot
                                </c:when>
                                <c:otherwise>
                                    <svg class="nav-icon-svg" style="width:12px;height:12px;margin-right:4px;" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg> Save Schedule Changes
                                </c:otherwise>
                            </c:choose>
                        </button>
                        <c:if test="${not empty editSchedule}">
                            <a href="${pageContext.request.contextPath}/instructor/dashboard" class="btn btn-outline btn-sm">Cancel Edit</a>
                        </c:if>
                    </div>
                </form>
            </div>

            <!-- Schedules List -->
            <table class="data-table">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Student</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Vehicle</th>
                        <th>Type</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty schedules}">
                            <tr><td colspan="8" class="empty-state">No lessons scheduled yet.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="sch" items="${schedules}" varStatus="s">
                                <tr>
                                    <td>${s.count}</td>
                                    <td><strong>${sch.studentName}</strong></td>
                                    <td>${sch.lessonDate}</td>
                                    <td>${sch.timeSlot}</td>
                                    <td>${sch.vehicleInfo}</td>
                                    <td>
                                        <span class="badge badge-info" style="text-transform: capitalize;">${sch.lessonType}</span>
                                    </td>
                                    <td>
                                        <span class="badge
                                            ${sch.status == 'scheduled' ? 'badge-info' :
                                              sch.status == 'completed' ? 'badge-success' : 'badge-danger'}">
                                            ${sch.status}
                                        </span>
                                    </td>
                                    <td>
                                        <div style="display:flex; gap:6px;">
                                            <a href="${pageContext.request.contextPath}/instructor/dashboard?editScheduleId=${sch.scheduleId}" class="btn btn-outline btn-sm" style="padding: 2px 6px;" title="Edit">
                                                <svg class="nav-icon-svg" style="width:12px;height:12px;" viewBox="0 0 24 24"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
                                            </a>
                                            <form action="${pageContext.request.contextPath}/instructor/dashboard" method="post" style="display:inline;" onsubmit="return confirm('Delete this lesson schedule?');">
                                                <input type="hidden" name="action" value="deleteSchedule"/>
                                                <input type="hidden" name="scheduleId" value="${sch.scheduleId}"/>
                                                <button type="submit" class="btn btn-danger btn-sm" style="padding: 2px 6px;" title="Delete">
                                                    <svg class="nav-icon-svg" style="width:12px;height:12px;stroke:#fff;" viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line></svg>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>
</div>
</body>
</html>
