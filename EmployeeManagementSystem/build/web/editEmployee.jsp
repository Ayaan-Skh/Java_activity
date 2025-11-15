<%@page import="com.employee.Employee"%>
<%@page import="com.employee.EmployeeDAO"%>
<%@page import="java.sql.Date"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Employee</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Employee Management System</h1>
            <p>Edit Employee Details</p>
        </header>
        
        <nav>
            <a href="index.jsp">Dashboard</a>
            <a href="addEmployee.jsp">Add Employee</a>
            <a href="viewEmployees.jsp">View Employees</a>
        </nav>
        
        <div class="content">
            <%
                String message = "";
                String messageType = "";
                
                int empId = 0;
                try {
                    empId = Integer.parseInt(request.getParameter("id"));
                } catch (NumberFormatException e) {
                    response.sendRedirect("viewEmployees.jsp");
                    return;
                }
                
                EmployeeDAO dao = new EmployeeDAO();
                Employee emp = dao.getEmployeeById(empId);
                
                if (emp == null) {
                    response.sendRedirect("viewEmployees.jsp");
                    return;
                }
                
                if (request.getMethod().equalsIgnoreCase("POST")) {
                    try {
                        emp.setName(request.getParameter("name"));
                        emp.setEmail(request.getParameter("email"));
                        emp.setPhone(request.getParameter("phone"));
                        emp.setDepartment(request.getParameter("department"));
                        emp.setSalary(Double.parseDouble(request.getParameter("salary")));
                        emp.setJoinDate(Date.valueOf(request.getParameter("joinDate")));
                        
                        boolean success = dao.updateEmployee(emp);
                        
                        if (success) {
                            message = "Employee updated successfully!";
                            messageType = "success";
                        } else {
                            message = "Failed to update employee. Please try again.";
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
                <h2>Edit Employee - ID: <%= emp.getId() %></h2>
                <form method="POST" action="editEmployee.jsp?id=<%= emp.getId() %>">
                    <div class="form-group">
                        <label for="name">Full Name *</label>
                        <input type="text" id="name" name="name" required value="<%= emp.getName() %>">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email" required value="<%= emp.getEmail() %>">
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone Number *</label>
                        <input type="tel" id="phone" name="phone" required value="<%= emp.getPhone() %>" pattern="[0-9]{10}">
                    </div>
                    
                    <div class="form-group">
                        <label for="department">Department *</label>
                        <select id="department" name="department" required>
                            <option value="IT" <%= emp.getDepartment().equals("IT") ? "selected" : "" %>>IT</option>
                            <option value="HR" <%= emp.getDepartment().equals("HR") ? "selected" : "" %>>HR</option>
                            <option value="Finance" <%= emp.getDepartment().equals("Finance") ? "selected" : "" %>>Finance</option>
                            <option value="Marketing" <%= emp.getDepartment().equals("Marketing") ? "selected" : "" %>>Marketing</option>
                            <option value="Operations" <%= emp.getDepartment().equals("Operations") ? "selected" : "" %>>Operations</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="salary">Salary (₹) *</label>
                        <input type="number" id="salary" name="salary" required value="<%= emp.getSalary() %>" step="0.01" min="0">
                    </div>
                    
                    <div class="form-group">
                        <label for="joinDate">Join Date *</label>
                        <input type="date" id="joinDate" name="joinDate" required value="<%= emp.getJoinDate() %>">
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">Update Employee</button>
                        <a href="viewEmployees.jsp" class="btn btn-secondary">Cancel</a>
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