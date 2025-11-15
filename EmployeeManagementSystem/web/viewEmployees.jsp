<%@page import="com.employee.Employee"%>
<%@page import="com.employee.EmployeeDAO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Employees</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <header>
            <h1>🏢 Employee Management System</h1>
            <p>View All Employees</p>
        </header>
        
        <nav>
            <a href="index.jsp">Dashboard</a>
            <a href="addEmployee.jsp">Add Employee</a>
            <a href="viewEmployees.jsp" class="active">View Employees</a>
        </nav>
        
        <div class="content">
            <div class="table-header">
                <h2>Employee List</h2>
                <a href="addEmployee.jsp" class="btn btn-primary">➕ Add New</a>
            </div>
            
            <%
                EmployeeDAO dao = new EmployeeDAO();
                List<Employee> employees = dao.getAllEmployees();
                
                if (employees.isEmpty()) {
            %>
                <div class="empty-state">
                    <p>No employees found. Add your first employee!</p>
                    <a href="addEmployee.jsp" class="btn btn-primary">Add Employee</a>
                </div>
            <%
                } else {
            %>
            
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Department</th>
                            <th>Salary</th>
                            <th>Join Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Employee emp : employees) {
                        %>
                        <tr>
                            <td><%= emp.getId() %></td>
                            <td><%= emp.getName() %></td>
                            <td><%= emp.getEmail() %></td>
                            <td><%= emp.getPhone() %></td>
                            <td><span class="badge"><%= emp.getDepartment() %></span></td>
                            <td>₹ <%= String.format("%.2f", emp.getSalary()) %></td>
                            <td><%= emp.getJoinDate() %></td>
                            <td class="action-buttons">
                                <a href="editEmployee.jsp?id=<%= emp.getId() %>" class="btn-action btn-edit">Edit</a>
                                <a href="deleteEmployee.jsp?id=<%= emp.getId() %>" 
                                   class="btn-action btn-delete" 
                                   onclick="return confirm('Are you sure you want to delete this employee?')">Delete</a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
            
            <div class="summary">
                <p>Total Employees: <strong><%= employees.size() %></strong></p>
            </div>
            
            <%
                }
            %>
        </div>
        
        <footer>
            <p>&copy; 2024 Employee Management System | College Mini Project</p>
        </footer>
    </div>
</body>
</html>