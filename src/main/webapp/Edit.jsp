<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import= "com.helper.*,org.hibernate.*,com.entities.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Page</title>
<%@ include file="all_js_css.jsp" %>
</head>
<body>
 <div class="container-fluid p-0 m-0">
      <%@ include file="Navbar.jsp" %>  
      <%@ include file="auth_check.jsp" %>
        
      <h1>This is edit page</h1>
    </div>
     <% int noteId = Integer.parseInt(request.getParameter("note_id"));
     Session s = FactoryProvider.getFactory().openSession();
		Note note = (Note)s.get(Note.class, noteId);
     %>
      <form action="UpdateServlet" method="post">
      <input value="<%= note.getId() %>" name="noteId" type="hidden" />
  <div class="mb-3">
    <label for="title" class="form-label">Title</label>
   <input name="title" required type="text" class="form-control" id="title" placeholder="Add here" value="<%= note.getTitle() %>" />
    
  </div>
  <div class="mb-3">
    <label for="content">Note Content</label>
    <textarea name = "content" required id="content" placeholder="Enter your content here" class="form-control" style=height:300px;  value="<%= note.getContent() %>"></textarea>
  </div>
  <div class="container text-center">
  <button type="submit" class="btn btn-success">Update</button>
</div>
</form>
     

</body>
</html>