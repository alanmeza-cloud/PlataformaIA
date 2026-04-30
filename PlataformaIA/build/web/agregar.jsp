<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Agregar</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{background:#0f172a;color:white;}
.card{background:#1e293b;border-radius:15px;}
</style>

</head>

<body>

<div class="container mt-5">

<div class="card p-4 shadow">

<h3>➕ Agregar Consejo</h3>

<form action="AgregarServlet" method="post">

<input class="form-control mb-3" name="titulo" placeholder="Título" required>

<textarea class="form-control mb-3" name="descripcion" placeholder="Descripción" required></textarea>

<button class="btn btn-success">Guardar</button>

<a href="dashboard.jsp" class="btn btn-secondary">Volver</a>

</form>

</div>

</div>

</body>
</html>