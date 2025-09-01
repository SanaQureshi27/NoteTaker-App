<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Notes</title>
 <%@ include file="all_js_css.jsp" %>
</head>
<body>

<div class="container-fluid p-0 m-0">
      <%@ include file="Navbar.jsp" %> 
      <%@ include file="auth_check.jsp" %>
         
    </div>
    <br>
    
    <h2>please fill your note detail</h2>
    <!--forms  -->
    <form action="SaveNoteServlet" method="post">
  <div class="mb-3">
    <label for="title" class="form-label">Title</label>
    <input name ="title" required type="text" class="form-control" id="title" aria-describedby="emailHelp" placeholder="Add here">
    
  </div>
  <div class="mb-3">
    <label for="content">Note Content</label>
    <textarea name = "content" required id="content" placeholder="Enter your content here" class="form-control" style=height:300px;></textarea>
  </div>
  <button type="submit" class="btn btn-primary">Add</button>
</form>

</body>
</html>