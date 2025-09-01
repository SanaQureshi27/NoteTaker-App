<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Note Taker</title>
    <%@ include file="all_js_css.jsp" %>
</head>
<body>
    <%@ include file="Navbar.jsp" %>

    <div class="container mt-5">
        <h2 class="text-center text-success">Register</h2>
        <form action="RegisterServlet" method="post" class="mt-4 mx-auto" style="max-width:400px;">
            <div class="mb-3">
                <label>Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>
            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-success w-100">Register</button>
        </form>
        <p class="text-center mt-3">Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
