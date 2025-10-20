<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="oracleDB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	String sql = "select m_no, m_name from tbl_member_202005";

	Connection conn = DBConnect.getConnection();
	PreparedStatement pstmt = conn.prepareStatement(sql);
	ResultSet rs = pstmt.executeQuery();
	
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/style.css?ver=3">
<script type="text/javascript">
	function chkVal() {
		var vData = document.vData;
		var confirm = document.getElementsByName("v_confirm");
		
		if (!vData.v_jumin.value) {
			alert("주민번호가 입력되지 않았습니다.");
			vData.v_jumin.focus();
			return false;
		}
		if (!vData.v_name.value) {
			alert("성명이 입력되지 않았습니다.");
			vData.v_name.focus();
			return false;
		}
		if (vData.m_no.value=="none") {
			alert("후보번호가 선택되지 않았습니다.");
			vData.m_no.focus();
			return false;
		}
		if (!vData.v_time.value) {
			alert("투표시간이 입력되지 않았습니다.");
			vData.v_time.focus();
			return false;
		}
		if (!vData.v_area.value) {
			alert("투표장소가 입력되지 않았습니다.");
			vData.v_area.focus();
			return false;
		}
		if (confirm[0].checked != true && confirm[1].checked != true) {
			alert("유권자확인이 선택되지 않았습니다.");
			return false;
		}
		
		alert("투표하기 정보가 정상적으로 등록 되었습니다.");
	}
	
	function re() {
		alert("정보를 지우고 처음부터 다시 입력합니다.");
		document.vData.reset();
		document.vData.v_jumin.focus();
	}
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>투표하기</h2>
		
		<form action="to_vote_p.jsp" name="vData" method="post" onsubmit="return chkVal()">
			<table class="inputTable">
				<tr>
					<th>주민번호</th>
					<td>
						<input type="text" name="v_jumin" size="30"><span>예: 8906153154726</span>
					</td>
				</tr>
				<tr>
					<th>성명</th>
					<td>
						<input type="text" name="v_name" size="20">
					</td>
				</tr>
				<tr>
					<th>후보번호</th>
					<td>
						<select name="m_no">
							<option value="none">후보선택</option>
							<option value="1">[1] 김후보</option>
							<option value="2">[2] 이후보</option>
							<option value="3">[3] 박후보</option>
							<option value="4">[4] 조후보</option>
							<option value="5">[5] 최후보</option>
						</select>
					</td>
				</tr>
				<tr>
					<th>투표시간</th>
					<td>
						<input type="text" name="v_time" size="20">
					</td>
				</tr>
				<tr>
					<th>투표장소</th>
					<td>
						<input type="text" name="v_area" size="20">
					</td>
				</tr>
				<tr>
					<th>유권자확인</th>
					<td>
						<input type="radio" name="v_confirm" value="Y"> 예
						<input type="radio" name="v_confirm" value="N"> 아니오
					</td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="submit" value="투표하기">
						<input type="button" value="다시쓰기" onclick="re()">
					</td>
				</tr>
			</table>
		</form>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>