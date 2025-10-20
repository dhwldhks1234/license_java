<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("UTF-8");

	String sql = "insert into exam_tbl_03 values (?, ?, ?, ?, ?)";

	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	
	
	pstmt.setString(1, request.getParameter("sno"));
	pstmt.setInt(2, Integer.parseInt(request.getParameter("kor")));
	pstmt.setInt(3, Integer.parseInt(request.getParameter("math")));
	pstmt.setInt(4, Integer.parseInt(request.getParameter("eng")));
	pstmt.setInt(5, Integer.parseInt(request.getParameter("hist")));
	
	pstmt.executeUpdate();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<jsp:include page="inputScore.jsp"></jsp:include>
</body>
</html>