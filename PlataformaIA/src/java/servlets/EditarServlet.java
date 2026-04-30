package servlets;

import util.DB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class EditarServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

request.setCharacterEncoding("UTF-8");

try{
int id = Integer.parseInt(request.getParameter("id"));
String titulo = request.getParameter("titulo");
String descripcion = request.getParameter("descripcion");

Connection con = DB.conectar();

PreparedStatement ps = con.prepareStatement(
"UPDATE consejos SET titulo=?, descripcion=? WHERE id=?"
);

ps.setString(1, titulo);
ps.setString(2, descripcion);
ps.setInt(3, id);

ps.executeUpdate();

response.sendRedirect("dashboard.jsp");

}catch(Exception e){
e.printStackTrace();
}
}
}