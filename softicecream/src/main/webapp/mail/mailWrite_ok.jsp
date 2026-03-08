<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.*" %>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>
<jsp:useBean id="mdto" class="com.softicecream.mail.MailDTO"></jsp:useBean>
<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("메일전송");
	String savapath=request.getRealPath("/mail/userfolder/");
	int maxSize = 20971520;
	MultipartRequest mr = new MultipartRequest(request, savapath, maxSize, "utf-8", new DefaultFileRenamePolicy());

	
	String id = (String)session.getAttribute("id"); //현재 로그인된 사용자 id 가져오기
	
	String receiver = mr.getParameter("receiverName"); // 받는 사람 이메일 가져오기
	String arr[] = receiver.split("@");
	String a ="";
	for(int i=0; i<arr.length; i++){
		if(i == 1){
			a = arr[i];	
		}
	}
	String receiverEmail = edao.getReceiverEmail(receiver); // DB에 저장되어있는지 비교
	
	if(receiver==null || receiver.equals("")){
		%>
		<script>
			window.alert('메일 전송 대상자의 이메일을 작성해주세요');
			location.href='mailWrite.jsp';
		</script>
		<%
	}else if(arr == null || arr.length == 0){
		%>
		<script>
			window.alert('메일 전송 대상자의 이메일 형식이 잘못되었습니다.');
			location.href='mailWrite.jsp';
		</script>
		<%
	}else if(!a.equals("softicecream.com")){
		%>
		<script>
			window.alert('메일 전송 대상자의 이메일 형식이 잘못되었습니다.');
			location.href='mailWrite.jsp';
		</script>
		<%
	}else if(receiverEmail == null || receiverEmail.equals("")){
		%>
		<script>
			window.alert('해당 사원의 이메일을 찾을 수 없습니다.');
			location.href='mailWrite.jsp';
		</script>
		<%
	}
	
	int ReceiverEidx = edao.getReceiverEidx(receiver); // 받는 사람의 사원번호 가져와버리기;;
	int senderEidx = edao.getSenderEidx(id); // 보내는 사람의 사원번호 가져와버리기;; (senderno)
	
	
	String mtitle = mr.getParameter("mtitle");
	String mcontent = mr.getParameter("mcontent");
	String fileArea = mr.getFilesystemName("mfname");
	
	mdto.setReceiverno(ReceiverEidx); //수신자(받는사람)
	mdto.setSenderno(senderEidx); //발송자(보내는사람)
	mdto.setMtitle(mtitle);
	mdto.setMcontent(mcontent);
	mdto.setMfname(fileArea);	
	
	int result = mdao.mailInsert(mdto);
	String msg = result>0?"메일 전송 완료":"메일 전송 실패";
%>
<script>
	window.alert('<%=msg%>');
	location.href='mailSent.jsp';
</script>