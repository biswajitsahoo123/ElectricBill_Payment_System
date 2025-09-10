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
import java.sql.SQLException;

/**
 * Servlet implementation class suscribeServlet
 */
@WebServlet("/suscribeServlet")
public class suscribeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        if (email != null && !email.isEmpty()) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/electricBill","root","Biswajit@8000");
                String sql = "INSERT INTO subscribers (email) VALUES (?)";
                PreparedStatement statement = connection.prepareStatement(sql);
                statement.setString(1, email);
                int rowsInserted = statement.executeUpdate();
                if (rowsInserted > 0) {
                    RequestDispatcher rd=request.getRequestDispatcher("homeelectric.jsp");
                    rd.include(request, response);
                } else {
                    out.println("<h3>Subscription failed. Please try again.</h3>");
                }
            } 
            catch (ClassNotFoundException e) {
    			// TODO Auto-generated catch block
    			e.printStackTrace();
    		} catch (SQLException e) {
    			// TODO Auto-generated catch block
    			e.printStackTrace();
    		}
        }
        else {
            out.println("<h3>Please enter a valid email address.</h3>");
        }
	}

}
