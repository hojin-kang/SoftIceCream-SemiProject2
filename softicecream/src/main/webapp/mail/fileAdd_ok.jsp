<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.io.*"%>    
<%@page import="java.util.*" %>
<%@page import="com.oreilly.servlet.*" %>

<%request.setCharacterEncoding("utf-8"); %>

<%
	String mfname = request.getParameter("mfname");
	String savepath = request.getRealPath("/mail/files/");
	int maxSize = 20971520;
	
	MultipartRequest mr = new MultipartRequest(request, savepath, maxSize, "utf-8", new DefaultFileRenamePolicy());
	mr.getFilesystemName("mfname");
	
	File f = new File(savepath+mfname);
	
	int size = 0;
	
	String temp = mr.getParameter("file");
	if(temp.equals("add")){
		if(f.isFile()){
			size += f.length();
			System.out.println(size);
			if(size>maxSize){
				%>
				<script>
					window.alert('용량을 초과하였습니다.');
				</script>
				<%
			}
		}
		response.sendRedirect("mailWrite.jsp?filename="+mfname);
	}
	
	System.out.println(mfname);
	System.out.println(savepath);
%>