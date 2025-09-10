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

@WebServlet("/ResistorServlet")
public class ResistorServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		String fullName=request.getParameter("fullName");
		String consumerId=request.getParameter("consumerId");
		String connectionType=request.getParameter("connectionType");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/electricBill","root","Biswajit@8000");
			
			PreparedStatement ps=con.prepareStatement("insert into billuserName values(?,?,?,?,?)");
			ps.setString(1,fullName);
			ps.setString(2,consumerId);
			ps.setString(3,connectionType);
			ps.setString(4, email);
			ps.setString(5, password);
			int count=ps.executeUpdate();
			if(count>=0) {
				response.setContentType("text/html");
				RequestDispatcher rd=request.getRequestDispatcher("/Login.jsp");
				rd.include(request, response);
			}
			else {
				response.setContentType("text/html");
				out.println("<h2 style='color:red>resistor unsuccessful</h2>");
				RequestDispatcher rd=request.getRequestDispatcher("/Login.jsp");
				rd.include(request, response);
			}
				
		}
		catch(Exception e) {
			e.printStackTrace();
		}

}
}
