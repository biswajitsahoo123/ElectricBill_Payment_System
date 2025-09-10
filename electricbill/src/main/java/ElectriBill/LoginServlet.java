package ElectriBill;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			PrintWriter out=response.getWriter();
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/electricBill","root","Biswajit@8000");
			String consumerId=request.getParameter("consumerId");
			String password=request.getParameter("password");
			PreparedStatement ps=con.prepareStatement("select * from billuserName where consumerId=? and password=? ");
			ps.setString(1, consumerId);
			ps.setString(2, password);
			ResultSet rs=ps.executeQuery();
			HttpSession session=request.getSession();
			RequestDispatcher rd=null;
			if(rs.next()) {
			session.setAttribute("fullName", rs.getString("fullName"));
				rd=request.getRequestDispatcher("homeelectric.jsp");
				
			}
			else {
				out.println("<font color=red size=18>login failed</font>");
				out.println("<a href=Login.jsp>try again !</a>");
			}
			rd.forward(request, response);
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
}
