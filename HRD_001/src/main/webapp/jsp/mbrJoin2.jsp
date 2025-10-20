<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	String sql = "select max(custno)+1 from member_tbl_02";
	
	// Conn 까지만 쓰고 자동완성
	Connection conn = DBConnect.getConnection();
	// prep 까지만 쓰고 자동완성
	PreparedStatement pstmt = conn.prepareStatement(sql);
	// 실행결과가 필요한 select문 이므로 results 까지 쓰고 자동완성
	// select 문은 executeQuery();
	// insert, update, delete 문은 executeUpdate();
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
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>홈쇼핑 회원등록</h2>
		<form action="mbrJoin_p.jsp" name="mbrData" method="post" onsubmit="return chkVal()">
			<table class="joinTable">
				<tr>
					<th>회원번호(자동발생)</th>
					<td><input type="text" name="custno" size="10" value="<%= rs.getString(1) %>" readonly></td>
				</tr>
				<tr>
					<th>회원성명</th>
					<td><input type="text" name="custname" size="10"></td>
				</tr>
				<tr>
					<th>회원전화</th>
					<td><input type="text" name="phone" size="15"></td>
				</tr>
				<tr>
					<th>회원주소</th>
					<td><input type="text" name="address" size="20"></td>
				</tr>
				<tr>
					<th>가입일자</th>
					<td><input type="text" name="joindate" size="10"></td>
				</tr>
				<tr>
					<th>고객등급</th>
					<td>
						<select name="grade">
							<option value="none">===== 선택 =====</option>
							<option value="A">VIP</option>
							<option value="B">일반</option>
							<option value="C">직원</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>도시코드</th>
					<td><input type="text" name="city" size="10"></td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit" value="등록">
						<input type="button" value="조회" onclick="location.href='mbrList.jsp'">
					</td>
				</tr>
			</table>
		</form>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>