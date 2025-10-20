<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="../css/style.css">
<script type="text/javascript">
	function chkVal() {
		var sData = document.sData;
		
		if (!sData.sno.value) {
			alert("학번을 입력하세요.");
			sData.focus();
			return false;
		}
		if (!sData.kor.value) {
			alert("국어점수를 입력하세요.");
			sData.focus();
			return false;
		}
		if (!sData.math.value) {
			alert("수학점수를 입력하세요.");
			sData.focus();
			return false;
		}
		if (!sData.eng.value) {
			alert("영어점수를 입력하세요.");
			sData.focus();
			return false;
		}
		if (!sData.hist.value) {
			alert("역사점수를 입력하세요.");
			sData.focus();
			return false;
		}
	}
</script>
</head>
<body>
	<jsp:include page="../include/header.jsp"></jsp:include>
	<jsp:include page="../include/nav.jsp"></jsp:include>
	
	<section id="section">
		<h2>성적 입력</h2>
		
		<form action="inputScore_p.jsp" method="post" name="sData" onsubmit="return chkVal()">
			 <table class="inputTable">
			 	<tr>
			 		<th>학번</th>
			 		<td><input type="text" name="sno" size="10"></td>
			 	</tr>
			 	<tr>
			 		<th>국어점수</th>
			 		<td><input type="text" name="kor" size="5"></td>
			 	</tr>
			 	<tr>
			 		<th>수학점수</th>
			 		<td><input type="text" name="math" size="5"></td>
			 	</tr>
			 	<tr>
			 		<th>영어점수</th>
			 		<td><input type="text" name="eng" size="5"></td>
			 	</tr>
			 	<tr>
			 		<th>역사점수</th>
			 		<td><input type="text" name="hist" size="5"></td>
			 	</tr>
			 	<tr>
			 		<td colspan="2"><input type="submit" value="등록하기"></td>
			 	</tr>
			 </table>
		</form>
	</section>
	
	<jsp:include page="../include/footer.jsp"></jsp:include>
</body>
</html>