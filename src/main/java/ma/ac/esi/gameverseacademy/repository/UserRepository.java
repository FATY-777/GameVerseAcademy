package ma.ac.esi.gameverseacademy.repository;

import java.beans.Statement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import ma.ac.esi.gameverseacademy.model.User;
import ma.ac.esi.gameverseacademy.util.DBUtil;

public class UserRepository {
	
	public boolean userExists( String email, String password) throws SQLException
	{
		
		String sql="SELECT * from users where email=? and password =?";
		
		Connection connection= DBUtil.getConnection();
		PreparedStatement statement;
		
		try {
			statement = connection.prepareStatement(sql);
			
			statement.setString(1, email);
			statement.setString(2, password);
			ResultSet resultset= statement.executeQuery();
			if (resultset.next())
				return true;
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
		
	}

	public User findUser(String login, String password) throws SQLException {
	    Connection conn = DBUtil.getConnection();

	    String sql = "SELECT * FROM users WHERE email=? AND password=?";
	    PreparedStatement ps = conn.prepareStatement(sql);

	    ps.setString(1, login);
	    ps.setString(2, password);

	    ResultSet rs = ps.executeQuery();

	    if (rs.next()) {
	        User user = new User();

	        user.setEmail(rs.getString("email"));
	        user.setPassword(rs.getString("password"));
	        user.setRole(rs.getString("role"));

	        return user;
	    }

	    return null;
	}
	
}
