<%@ page import="java.sql.*,util.DB"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = DB.conectar();
PreparedStatement ps = con.prepareStatement("DELETE FROM consejos WHERE id=?");
ps.setInt(1,id);
ps.executeUpdate();

response.sendRedirect("dashboard.jsp");
%>