package servlets;

import util.DB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AgregarServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

request.setCharacterEncoding("UTF-8");
response.setContentType("text/html;charset=UTF-8");

try{

String titulo = request.getParameter("titulo");
String descripcion = request.getParameter("descripcion");

Connection con = DB.conectar();

// 🔥 VALIDACIÓN CLAVE
if(con == null){
response.getWriter().write("❌ ERROR: Sin conexión a BD");
return;
}

PreparedStatement ps = con.prepareStatement(
"INSERT INTO consejos(titulo,descripcion) VALUES(?,?)"
);

ps.setString(1, titulo);
ps.setString(2, descripcion);

int r = ps.executeUpdate();

// 🔥 VERIFICAR SI INSERTÓ
if(r > 0){
response.sendRedirect("dashboard.jsp");
}else{
response.getWriter().write("❌ No se pudo guardar");
}

}catch(Exception e){
e.printStackTrace();
response.getWriter().write("ERROR: " + e.toString());
}
}
}