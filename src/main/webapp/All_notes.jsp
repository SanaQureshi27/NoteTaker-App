<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.hibernate.Session"%>
<%@ page import="org.hibernate.query.Query"%>
<%@ page import="java.util.List"%>
<%@ page import="com.helper.FactoryProvider"%>
<%@ page import="com.entities.Note"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Notes : Note Taker</title>
    <%@ include file="all_js_css.jsp" %>
    <%@ include file="auth_check.jsp" %>
    
</head>
<body>
    <div class="container-fluid p-0 m-0">
        <%@ include file="Navbar.jsp" %>  
        <br>
        <h1 class="text-uppercase">All Notes:</h1>  

        <%
            Session s = FactoryProvider.getFactory().openSession();
        Query<Note> q = s.createQuery("from Note where user.id = :uid", Note.class);
        q.setParameter("uid", currentUser.getId()); // set the parameter!
        List<Note> list = q.list();

            s.close();

            for(Note note : list) {
        %>
            <div class="card mt-3">
            <img class="card-img-top m-1 mx-auto" style="max-width:50px;" src="img/stickynotes.png" alt="Card img cap">
                <div class="card-body px-5">
                    <h5 class="card-title"><b><%= note.getTitle() %></b></h5>
                    <p class="card-text"><%= note.getContent() %></p>
                    <p class="card-text"><small class="text-muted"s><b class="text-primary"> Added: <%= note.getAddedDate() %></b></small></p>
					<div class="container text-center">
						<a href="DeleteServlet?note_id=<%= note.getId()%>" class="btn btn-danger">Delete</a>
						<a href="Edit.jsp?note_id=<%= note.getId()%>" class="btn btn-primary">Edit</a>
					</div>
                
                </div>
            </div>
        <%
            }
        %>
    </div>
</body>
</html>
