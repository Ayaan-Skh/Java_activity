<%@page import="com.employee.EmployeeDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Employee</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Employee Management System</h1>
            <p>Delete Employee</p>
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
                
                try {
                    int empId = Integer.parseInt(request.getParameter("id"));
                    EmployeeDAO dao = new EmployeeDAO();
                    
                    boolean success = dao.deleteEmployee(empId);
                    
                    if (success) {
                        message = "Employee deleted successfully!";
                        messageType = "success";
                    } else {
                        message = "Failed to delete employee. Please try again.";
                        messageType = "error";
                    }
                } catch (Exception e) {
                    message = "Error: " + e.getMessage();
                    messageType = "error";
                }
            %>
            
            <div class="message <%= messageType %>">
                <%= message %>
            </div>
            
            <div class="form-actions" style="text-align: center; margin-top: 30px;">
                <a href="viewEmployees.jsp" class="btn btn-primary">Back to Employee List</a>
                <a href="index.jsp" class="btn btn-secondary">Go to Dashboard</a>
            </div>
        </div>
        
        <footer>
            <p>&copy; 2024 Employee Management System | College Mini Project</p>
        </footer>
    </div>
</body>
</html>