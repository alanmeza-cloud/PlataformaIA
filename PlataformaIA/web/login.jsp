<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{background:#0f172a;color:white;}
.card{background:#1e293b;border-radius:15px;}
</style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="card p-4 shadow" style="width:350px">

<h3 class="text-center">🔐 Login</h3>

<form action="LoginServlet" method="post">
<input class="form-control mb-3" name="correo" placeholder="Correo" required>
<input class="form-control mb-3" type="password" name="password" placeholder="Contraseña" required>
<button class="btn btn-primary w-100">Entrar</button>
</form>

<a href="registro.jsp">Crear cuenta</a>

</div>
</div>

</body>
</html>