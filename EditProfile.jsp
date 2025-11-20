<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
     <center>
           <h1>
               <%
                 UserBean ub=(UserBean)application.getAttribute("UserBean");
                 String fn=(String)request.getAttribute("fname");
                 out.println("This session belongs to "+fn+"<br><br>");
               %>
               
               <form action="update" method="post">
                  FirstName <input type="text" name="f_name" value="<%= ub.getU_fname() %>"><br><br>
                  LastName <input type="text" name="l_name" value="<%= ub.getU_lname() %>"><br><br>
                  Mail_id <input type="text" name="mail_id" value="<%= ub.getU_mail() %>"><br><br>
                  Phone <input type="text" name="phn_no" value="<%= ub.getU_phone() %>"><br><br>
                  <input type="submit" value="Update">
               </form>
           </h1>
</body>
</html>