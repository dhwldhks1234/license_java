<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/style.css?ver=2">
<script type="text/javascript">
	function chkVal() {
		if(!document.mData.in_custno.value) {
			alert("회원번호를 입력하세요.");
			document.mData.custname.focus();
			return false;
		}
	}
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>회원조회</h2>
		<form action="mbrSearch_p.jsp" name="mData" method="post" onsubmit="return chkVal()">
			<table class="joinTable">
				<tr>
					<th>회원번호</th>
					<td><input type="text" name="in_custno" size="10"></td>
				</tr>
				<tr>
					<td colspan="2">
						<input type="button" value="취소" onclick="location.href='mbrList.jsp'">
						<input type="submit" value="조회" onclick="location.href='mbrSearch_p.jsp'">
					</td>
				</tr>
			</table>
		</form>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>