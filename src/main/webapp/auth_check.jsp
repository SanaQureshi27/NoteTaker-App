<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    com.entities.User user = (com.entities.User) session.getAttribute("current-user");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>