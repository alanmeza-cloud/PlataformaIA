<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registro</title>
</head>

<body>

<h2>Registro</h2>

<form action="RegistroServlet" method="post">
<input name="nombre" placeholder="Nombre"><br>
<input name="correo" placeholder="Correo"><br>
<input type="password" name="password" placeholder="Contraseña"><br>
<button>Registrar</button>
</form>

</body>
</html>