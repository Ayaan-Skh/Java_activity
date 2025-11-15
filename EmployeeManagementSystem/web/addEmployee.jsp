<%@page import="com.employee.Employee"%>
<%@page import="com.employee.EmployeeDAO"%>
<%@page import="java.sql.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Employee</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Employee Management System</h1>
            <p>Add New Employee</p>
        </header>
        
        <nav>
            <a href="index.jsp">Dashboard</a>
            <a href="addEmployee.jsp" class="active">Add Employee</a>
            <a href="viewEmployees.jsp">View Employees</a>
        </nav>
        
        <div class="content">
            <%
                String message = "";
                String messageType = "";
                
                if (request.getMethod().equalsIgnoreCase("POST")) {
                    try {
                        String name = request.getParameter("name");
                        String email = request.getParameter("email");
                        String phone = request.getParameter("phone");
                        String department = request.getParameter("department");
                        double salary = Double.parseDouble(request.getParameter("salary"));
                        Date joinDate = Date.valueOf(request.getParameter("joinDate"));
                        
                        Employee emp = new Employee(name, email, phone, department, salary, joinDate);
                        EmployeeDAO dao = new EmployeeDAO();
                        
                        boolean success = dao.addEmployee(emp);
                        
                        if (success) {
                            message = "Employee added successfully!";
                            messageType = "success";
                        } else {
                            message = "Failed to add employee. Please try again.";
                            messageType = "error";
                        }
                    } catch (Exception e) {
                        message = "Error: " + e.getMessage();
                        messageType = "error";
                    }
                }
            %>
            
            <% if (!message.isEmpty()) { %>
                <div class="message <%= messageType %>">
                    <%= message %>
                </div>
            <% } %>
            
            <div class="form-container">
                <h2>Add New Employee</h2>
                <form method="POST" action="addEmployee.jsp">
                    <div class="form-group">
                        <label for="name">Full Name *</label>
                        <input type="text" id="name" name="name" required placeholder="Enter full name">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email" required placeholder="employee@company.com">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone Number *</label>
                        <input type="tel" id="phone" name="phone" required placeholder="10-digit number" pattern="[0-9]{10}">
                    </div>
                    
                    <div class="form-group">
                        <label for="department">Department *</label>
                        <select id="department" name="department" required>
                            <option value="">Select Department</option>
                            <option value="IT">IT</option>
                            <option value="HR">HR</option>
                            <option value="Finance">Finance</option>
                            <option value="Marketing">Marketing</option>
                            <option value="Operations">Operations</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="salary">Salary (₹) *</label>
                        <input type="number" id="salary" name="salary" required placeholder="Enter salary" step="0.01" min="0">
                    </div>
                    
                    <div class="form-group">
                        <label for="joinDate">Join Date *</label>
                        <input type="date" id="joinDate" name="joinDate" required>
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">Add Employee</button>
                        <button type="reset" class="btn btn-secondary">Clear Form</button>
                        <a href="viewEmployees.jsp" class="btn btn-outline">View All Employees</a>
                    </div>
                </form>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2024 Employee Management System | College Mini Project</p>
        </footer>
    </div>
</body>
</html>