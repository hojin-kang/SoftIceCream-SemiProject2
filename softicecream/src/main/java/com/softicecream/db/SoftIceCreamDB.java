package com.softicecream.db;

import java.sql.*;
import javax.sql.*;
import javax.naming.*;

public class SoftIceCreamDB {

	static DataSource ds;
	
	static {
		try {
			Context initContext = new InitialContext();
			Context envContext  = (Context)initContext.lookup("java:/comp/env");
			ds = (DataSource)envContext.lookup("jdbc/myoracle");
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}
	
	public static Connection getCon() throws Exception{
		return ds.getConnection();
	}
	
}
