<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	// 한글로 넘어온 데이터 처리를 위해 꼭!!! 해줘야 한다!!
	// 특히 insert, update 처리시 필수이다!!!
	request.setCharacterEncoding("UTF-8");
	String sql = "insert into member_tbl_02 values (?, ?, ?, ?, ?, ?, ?)";
	// insert into member_tbl_02 values (100007, '홍길동', '010-1111-2222', '경기도 성남시', '2025-01-04', 'A', '07')

	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	
	// mbrJoin.jsp의 form 에서 넘어온 데이터는 String 타입으로 보면 된다!! (데이터는 파라미터로 넘어옴)
	// 그래서 setInt를 사용해서 DB에 저장할 경우 타입 변경이 필요하다!
	// 나머지는 타입 변경없이 사용가능하다.
	// request.getParameter("") -> 이 형식으로 파라미터를 가져로면 해당 자료의 타입은 String이다.
	pstmt.setInt(1, Integer.parseInt(request.getParameter("custno")));
	pstmt.setString(2, request.getParameter("custname"));
	pstmt.setString(3, request.getParameter("phone"));
	pstmt.setString(4, request.getParameter("address"));
	pstmt.setString(5, request.getParameter("joindate"));
	pstmt.setString(6, request.getParameter("grade"));
	pstmt.setString(7, request.getParameter("city"));
	
	pstmt.executeUpdate();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<jsp:forward page="mbrJoin.jsp"></jsp:forward>
</body>
</html>