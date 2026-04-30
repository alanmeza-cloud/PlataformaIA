package servlets;

import util.DB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegistroServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

request.setCharacterEncoding("UTF-8");
response.setContentType("text/html;charset=UTF-8");

try{
String nombre = request.getParameter("nombre");
String correo = request.getParameter("correo");
String password = request.getParameter("password");

Connection con = DB.conectar();

PreparedStatement ps = con.prepareStatement(
"INSERT INTO usuarios(nombre,correo,password) VALUES(?,?,?)"
);

ps.setString(1, nombre);
ps.setString(2, correo);
ps.setString(3, password);

ps.executeUpdate();

response.sendRedirect("login.jsp");

}catch(Exception e){
e.printStackTrace();
response.getWriter().write("Error: "+e.getMessage());
}
}
}