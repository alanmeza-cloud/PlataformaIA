<%@ page import="java.sql.*,util.DB"%>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DB.conectar();
PreparedStatement ps = con.prepareStatement("SELECT * FROM consejos WHERE id=?");
ps.setInt(1,id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<form action="EditarServlet" method="post">
<input type="hidden" name="id" value="<%=id%>">
<input name="titulo" value="<%=rs.getString("titulo")%>"><br>
<textarea name="descripcion"><%=rs.getString("descripcion")%></textarea><br>
<button>Actualizar</button>
</form>