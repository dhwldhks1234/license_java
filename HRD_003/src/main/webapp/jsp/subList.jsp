<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("UTF-8");

	String sql = "select c.sub_id, c.sub_name, c.credit, l.name, case c.week when 1 then '월요일' when 2 then '화요일' when 3 then '수요일' when 4 then '목요일' when 5 then '금요일' when 6 then '토요일' end week, substr(lpad(c.start_hour,4,'0'),1,2)||':'||substr(lpad(c.start_hour,4,'0'),3,2) start_hour, substr(lpad(c.end_hour,4,'0'),1,2)||':'||substr(lpad(c.end_hour,4,'0'),3,2) end_hour from COURSE_TBL_02 c, LECTURER_TBL_02 l where c.lec_id = l.id";
	
	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	ResultSet rs = pstmt.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>수강신청 도우미</title>
<link rel="stylesheet" href="../css/style.css?ver=1">
<script type="text/javascript">
	function chkDel(sub_id) {
		msg = "정말 삭제하시겠습니까?";
		if(confirm(msg)!=0) {
			alert("삭제하였습니다.");
			location.href="subDel.jsp?sub_id="+sub_id;
		} else {
			alert("취소하였습니다.");
		}
	}
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>소제목</h2>
		
		<table>
			<thead>
				<tr>
					<th>과목코드</th>
					<th>과목명</th>
					<th>학점</th>
					<th>담당강사</th>
					<th>요일</th>
					<th>시작시간</th>
					<th>종료시간</th>
					<th>관리</th>
				</tr>
			</thead>
			<tbody>
			<% while(rs.next()) { %>
				<tr>
					<td><%= rs.getString(1) %></td>
					<td><%= rs.getString(2) %></td>
					<td><%= rs.getString(3) %></td>
					<td><%= rs.getString(4) %></td>
					<td><%= rs.getString(5) %></td>
					<td><%= rs.getString(6) %></td>
					<td><%= rs.getString(7) %></td>
					<td>
						<input type="button" value="수정" onclick="location.href='subUpt.jsp?sub_id=<%= rs.getString("sub_id") %>'">
						/ <input type="button" value="삭제" onclick="chkDel(<%= rs.getString("sub_id")%>)">
					</td>
				</tr>
				<% } %>
				<tr>
					<td colspan="8">
						<input type="button" value="작성" onclick="location.href='subAdd.jsp'">
					</td>
				</tr>
			</tbody>
		</table>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>