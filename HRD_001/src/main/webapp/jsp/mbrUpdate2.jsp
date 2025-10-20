<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	String sql = "select custno, custname, phone, address, to_char(joindate, 'YYYY-MM-DD') joindate, grade, city from member_tbl_02 where custno=" + request.getParameter("custno");
	
	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	ResultSet rs = pstmt.executeQuery();
	
	rs.next();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/style.css?ver=3">
<script type="text/javascript">
	function chkVal() {
		var mdata = document.mbrData;
		
		if (!mdata.custname.value) {
			alert("회원성명을 입력하세요.");
			mdata.custname.focus();
			return false;
		}
		if (!mdata.phone.value) {
			alert("전화번호를 입력하세요.");
			mdata.phone.focus();
			return false;
		}
		if (!mdata.address.value) {
			alert("주소를 입력하세요.");
			mdata.address.focus();
			return false;
		}
		if (!mdata.joindate.value) {
			alert("가입일자를 입력하세요.");
			mdata.joindate.focus();
			return false;
		}
		if (mdata.grade.value=="none") {
			alert("고객등급을 선택하세요.");
			mdata.grade.focus();
			return false;
		}
		if (!mdata.city.value) {
			alert("도시코드를 입력하세요.");
			mdata.city.focus();
			return false;
		}
	}
	
	function chkDel(custno) {
		msg = "정말 삭제하시겠습니까?";
		if (confirm(msg)!=0) {
			alert("삭제합니다.");
			location.href="mbrDel_p.jsp?custno="+custno;
		} else {
			alert("취소");
		}
	}
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>홈쇼핑 회원수정</h2>
		<form action="mbrUpdate_p.jsp" name="mbrData" method="post" onsubmit="return chkVal()">
			<table class="joinTable">
				<tr>
					<th>회원번호(자동발생)</th>
					<td><input type="text" name="custno" size="10" value="<%= rs.getString(1) %>" readonly></td>
				</tr>
				<tr>
					<th>회원성명</th>
					<td><input type="text" name="custname" size="10" value="<%= rs.getString(2) %>"></td>
				</tr>
				<tr>
					<th>회원전화</th>
					<td><input type="text" name="phone" size="15" value="<%= rs.getString(3) %>"></td>
				</tr>
				<tr>
					<th>회원주소</th>
					<td><input type="text" name="address" size="20" value="<%= rs.getString(4) %>"></td>
				</tr>
				<tr>
					<th>가입일자</th>
					<td><input type="text" name="joindate" size="10" value="<%= rs.getString(5) %>"></td>
				</tr>
				<tr>
					<th>고객등급</th>
					<td>
						<select name="grade">
							<option value="none">===== 선택 =====</option>
							<% if(rs.getString(6).equals("A")) { %>
								<option value="A" selected>VIP</option>
								<option value="B">일반</option>
								<option value="C">직원</option>
							<% } %>
							<% if(rs.getString(6).equals("B")) { %>
								<option value="A">VIP</option>
								<option value="B" selected>일반</option>
								<option value="C">직원</option>
							<% } %>
							<% if(rs.getString(6).equals("C")) { %>
								<option value="A">VIP</option>
								<option value="B">일반</option>
								<option value="C" selected>직원</option>
							<% } %>
						</select>
					</td>
				</tr>
				<tr>
					<th>도시코드</th>
					<td><input type="text" name="city" size="10" value="<%= rs.getString(7) %>"></td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit" value="수정">
						<input type="button" value="조회" onclick="location.href='mbrList.jsp'">
						<!-- 공개문제 없는 내용인데 공부차원에서 추가 -->
						<input type="button" value="삭제" onclick="chkDel(<%= rs.getString(1)%>)">
					</td>
				</tr>
			</table>
		</form>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>