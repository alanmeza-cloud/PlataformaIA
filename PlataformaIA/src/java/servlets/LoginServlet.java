package servlets;

import util.DB;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

request.setCharacterEncoding("UTF-8");

try{
String correo = request.getParameter("correo");
String password = request.getParameter("password");

Connection con = DB.conectar();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM usuarios WHERE correo=? AND password=?"
);

ps.setString(1, correo);
ps.setString(2, password);

ResultSet rs = ps.executeQuery();

if(rs.next()){
HttpSession s = request.getSession();
s.setAttribute("nombre", rs.getString("nombre"));
response.sendRedirect("dashboard.jsp");
}else{
response.getWriter().write("❌ Datos incorrectos");
}

}catch(Exception e){
e.printStackTrace();
}
}
}