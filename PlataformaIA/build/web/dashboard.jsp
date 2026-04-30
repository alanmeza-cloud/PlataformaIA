<%@ page import="java.sql.*,util.DB"%>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
Connection con = DB.conectar();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM consejos");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{background:#0f172a;color:white;}
.card{background:#1e293b;border-radius:15px;}
</style>
</head>

<body>

<div class="container mt-4">

<h2 class="text-center">📊 Consejos IA</h2>

<a href="agregar.jsp" class="btn btn-success mb-3">➕ Agregar</a>

<div class="row">

<% while(rs.next()){ %>

<div class="col-md-4 mb-3">
<div class="card p-3 shadow">

<h5><%=rs.getString("titulo")%></h5>
<p><%=rs.getString("descripcion")%></p>

<a href="editar.jsp?id=<%=rs.getInt("id")%>" class="btn btn-warning btn-sm">Editar</a>
<a href="eliminar.jsp?id=<%=rs.getInt("id")%>" class="btn btn-danger btn-sm">Eliminar</a>

</div>
</div>

<% } %>

</div>
</div>

</body>
</html>