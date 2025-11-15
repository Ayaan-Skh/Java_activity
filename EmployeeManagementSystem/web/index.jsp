<%@page import="com.employee.EmployeeDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Employee Management System</h1>
            <p>Manage your workforce efficiently</p>
        </header>
        
        <nav>
            <a href="index.jsp" class="active">Dashboard</a>
            <a href="addEmployee.jsp">Add Employee</a>
            <a href="viewEmployees.jsp">View Employees</a>
        </nav>
        
        <div class="dashboard">
            <h2>Dashboard</h2>
            
            <%
                EmployeeDAO dao = new EmployeeDAO();
                int totalEmployees = dao.getTotalEmployees();
            %>
            
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-icon">👥</div>
                    <div class="stat-info">
                        <h3><%= totalEmployees %></h3>
                        <p>Total Employees</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon">📋</div>
                    <div class="stat-info">
                        <h3>5</h3>
                        <p>Departments</p>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon">✅</div>
                    <div class="stat-info">
                        <h3>Active</h3>
                        <p>System Status</p>
                    </div>
                </div>
            </div>
            
            <div class="quick-actions">
                <h3>Quick Actions</h3>
                <div class="action-buttons">
                    <a href="addEmployee.jsp" class="btn btn-primary">➕ Add New Employee</a>
                    <a href="viewEmployees.jsp" class="btn btn-secondary">📊 View All Employees</a>
                </div>
            </div>
            
            <div class="info-section">
                <h3>System Information</h3>
                <ul>
                    <li>✓ Database: MySQL (XAMPP)</li>
                    <li>✓ Backend: Java JDBC</li>
                    <li>✓ Frontend: JSP</li>
                    <li>✓ Server: Apache Tomcat</li>
                </ul>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2024 Employee Management System | College Mini Project</p>
        </footer>
    </div>
</body>
</html>