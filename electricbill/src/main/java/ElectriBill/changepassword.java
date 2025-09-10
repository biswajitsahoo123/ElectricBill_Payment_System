package ElectriBill;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Servlet implementation class changepassword
 */
@WebServlet("/changepassword")
public class changepassword extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String consumerId = request.getParameter("consumerId");
	    String password1 = request.getParameter("password1");
	    String password2 = request.getParameter("password2");
	    response.setContentType("text/html");
	    PrintWriter out = response.getWriter();
	    if (!password1.equals(password2)) {
	        out.println("<h3>New password and confirm password do not match.</h3>");
	        return;
	    }
	    
	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/electricBill","root","Biswajit@8000");
	        String checkPasswordQuery = "select * from billuserName where consumerId=? ";
	        PreparedStatement checkStmt = connection.prepareStatement(checkPasswordQuery);
	        checkStmt.setString(1, consumerId);
	        ResultSet rs = checkStmt.executeQuery();
	        RequestDispatcher rd=null;
	        if (rs.next()) {
	            String updatePasswordQuery = "UPDATE billuserName SET password = ? WHERE consumerId = ?";
	            PreparedStatement updateStmt = connection.prepareStatement(updatePasswordQuery);
	            updateStmt.setString(1, password1);
	            updateStmt.setString(2, consumerId);
	            updateStmt.executeUpdate();
	            rd=request.getRequestDispatcher("Login.jsp");
	        } else {
	        	out.println("<font color=red size=18> something went wrong.</font>");
	        	out.println("<font color=red size=18> failed to chage </font>");
				out.println("<a href=changePassword.jsp>try again !</a>");
	        }
            rd.forward(request, response);
	    }
	    catch (Exception e) {
	        e.printStackTrace();
	        out.println("<h2>ConsumerId not found</h2>");
	    }
	    
	}

}
