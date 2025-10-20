<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	String sql = "select substr(s.sno, 1, 1) grade, substr(s.sno, 2, 2) class, substr(s.sno, 4, 2) classnum, s.name, e. kor, e.math, e.eng, e.hist, (e.kor+e.math+e.eng+e.hist) sum, (e.kor+e.math+e.eng+e.hist)/4 avg, rank() over (order by (e.kor+e.math+e.eng+e.hist) desc) rank from student_tbl_03 s, exam_tbl_03 e where s.sno = e.sno";

	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	ResultSet rs = pstmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/style.css">
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>학생성적</h2>
		
		<table>
			<thead>
				<tr>
					<th>학년</th>
					<th>반</th>
					<th>번호</th>
					<th>이름</th>
					<th>국어</th>
					<th>수학</th>
					<th>영어</th>
					<th>역사</th>
					<th>합계</th>
					<th>평균</th>
					<th>순위</th>
				</tr>
			</thead>
			<tbody>
			<%
				int kor = 0;
				int math = 0;
				int eng = 0;
				int hist = 0;
				int cnt = 0;
			
				while(rs.next()) {
			%>
				<tr>
					<td><%= rs.getString(1) %></td>
					<td><%= rs.getString(2) %></td>
					<td><%= rs.getString(3) %></td>
					<td><%= rs.getString(4) %></td>
					<td><%= rs.getString(5) %></td>
					<td><%= rs.getString(6) %></td>
					<td><%= rs.getString(7) %></td>
					<td><%= rs.getString(8) %></td>
					<td><%= rs.getString(9) %></td>
					<td><%= rs.getString(10) %></td>
					<td><%= rs.getString(11) %></td>
				</tr>
			<%
					kor = kor + rs.getInt(5);
					math = math + rs.getInt(6);
					eng = eng + rs.getInt(7);
					hist = hist + rs.getInt(8);
					cnt++;
				}
			%>
				<tr>
					<td colspan="4">총합계</td>
					<td><%= kor %></td>
					<td><%= math %></td>
					<td><%= eng %></td>
					<td><%= hist %></td>
					<td><%= kor+math+eng+hist %></td>
					<td><%= (kor+math+eng+hist)/4 %></td>
					<td></td>
				</tr>
				<tr>
					<td colspan="4">총평균</td>
					<td><%= kor/cnt %></td>
					<td><%= math/cnt %></td>
					<td><%= eng/cnt %></td>
					<td><%= hist/cnt %></td>
					<td><%= (kor+math+eng+hist)/cnt %></td>
					<td><%= (kor+math+eng+hist)/(4*cnt) %></td>
					<td></td>
				</tr>
			</tbody>
		</table>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>