<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO"
	scope="application"></jsp:useBean>
<%@ page import="java.util.*"%>
<%@page import="com.softicecream.emp.EmployeeDTO"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>

<%
String id = (String) session.getAttribute("id");
String username = (String) session.getAttribute("userName");

if (id == null || id.equals("")) {
%>
<script>
	window.alert('잘못된 접근입니다.');
	location.href = '/softicecream/login/login.jsp';
</script>
<%
return;
}
ArrayList<String[]> log = new ArrayList<String[]>();
String[] log_s = new String[4];
int log_count = ldao.getCount() + 1;
ldao.setCount(log_count);
Calendar now1 = Calendar.getInstance();
int year1 = now1.get(Calendar.YEAR);
int month1 = now1.get(Calendar.MONTH) + 1;
int date1 = now1.get(Calendar.DATE);
int hour1 = now1.get(Calendar.HOUR_OF_DAY);
int min1 = now1.get(Calendar.MINUTE);
int sec1 = now1.get(Calendar.SECOND);
System.out.println(sec1);
String time1 = String.format("%04d-%02d-%02d %02d:%02d:%02d", year1, month1, date1, hour1, min1, sec1);
System.out.println(time1);
String url = request.getRequestURI();
String act = ldao.getAct();
log_s[0] = id;
log_s[1] = url;
log_s[2] = time1;
log_s[3] = act;

ldao.addlog(log_s);

if (log_count % 10 == 0) {
int how = ldao.insertlog();
System.out.println("log" + how + "개 업로드");
}

ldao.setAct("방문");
%>
<header class="header">
	<!-- 왼쪽 -->
	<div class="header__left">
		<img src="/softicecream/logoImg/SoftIceCreamLogo.png" alt="회사로고"
			class="header__logo__img">
		<h1 class="header__logo__title">
			<a href="/softicecream/main.jsp">Soft Ice Cream</a>
		</h1>
	</div>

	<!-- 중앙(검색창) -->
	<div class="header__center">
		<div class="search-wrapper">
			<input class="header__searchBox" type="text"
				placeholder="검색어를 입력해주세요." id="searchList" oninput="showList()"
				onkeydown="keyDown(event)">

			<!-- 검색 리스트 -->
			<div id="autoList" class="auto-list"></div>

			<img src="/softicecream/logoImg/search.png" class="search-icon">
		</div>
	</div>
	<!-- 오른쪽 -->
	<div class="header__right">
		<h3 id="LoginUserName"><%=username%>님 환영합니다.
		</h3>
		<a href="/softicecream/mypage/myPageUpdate.jsp"><img
			id="profilePhoto" class="header__userlogo__img"
			src="/softicecream/images/<%=edao.getPhoto(id)%>"></a>
	</div>
	<%
	ArrayList<EmployeeDTO> sear = edao.getEmpName();
	%>
	<script>
document.getElementById('searchList').addEventListener("keypress", function(e){
    if(e.key === "\\" || e.key === "%"){
        e.preventDefault();
    }
});

const items = ["자유 게시판", "자료 게시판", "공지사항 게시판", "조직도", "받은 메일함", "보낸 메일함", "메일쓰기", "회의실", "회의실 예약",
    <%for (int i = 0; i < sear.size(); i++) {%>
        "<%=sear.get(i).getName()%><%="("+sear.get(i).getEidx()+")"%>",
    <%}%>
];

const autoBox = document.getElementById("autoList");
const input = document.getElementById("searchList");

function showList() {
    const value = input.value.trim();
    autoBox.innerHTML = "";

    if (value === "") {
        autoBox.style.display = "none";
        return;
    }

    let result = items.filter(v => v.toLowerCase().includes(value.toLowerCase()));

    if (result.length === 0) {
        autoBox.style.display = "none";
        return;
    }

    autoBox.style.display = "block";

    result.forEach(item => {
        const regex = new RegExp(`(${value})`, "gi");
        const highlighted = item.replace(regex, `<span class="highlighted">$1</span>`);

        const div = document.createElement("div");
        div.className = "auto-item";
        div.innerHTML = highlighted;

        div.onclick = () => {
            input.value = item;
            autoBox.style.display = "none";
        };

        autoBox.appendChild(div);
    });
}


function keyDown(e){
    if(e.key === "Enter"){
        const v = input.value;

        switch(v){
            case "자유 게시판": location.href="/softicecream/freeBoard/freeBoard.jsp"; break;
            case "자료 게시판": location.href="/softicecream/databoard/dataBoard.jsp"; break;
            case "공지사항 게시판": location.href="/softicecream/noticeBoard/noticeBoard.jsp"; break;
            case "받은 메일함": location.href="/softicecream/mail/mail.jsp"; break;
            case "조직도": location.href="/softicecream/roleTree/roleTree.jsp"; break;
            case "회의실": location.href="/softicecream/meetingRoom/meetingRoomStatus.jsp"; break;
            case "회의실 예약": location.href="/softicecream/meetingRoom/meetingRoomStatus.jsp"; break;

            <%for (int i = 0; i < sear.size(); i++) {%>
            case "<%=sear.get(i).getName()%>(<%=sear.get(i).getEidx()%>)":
                location.href="/softicecream/roleTree/roleTree.jsp?name=" +v.substring(0,input.value.lastIndexOf("("))+"&eidx="+input.value.substring(input.value.lastIndexOf("(")+1,input.value.lastIndexOf(")"));
                break;
            <%}%>

            default:
                location.href="/softicecream/notFound.jsp?search=" + v;
        }
    }
}
</script>
</header>