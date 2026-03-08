<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"/>
<%
String[] eidxs_s = request.getParameterValues("eidx");
String[] deptnos_s = request.getParameterValues("deptno");
String[] roles = request.getParameterValues("role");
String[] grades = request.getParameterValues("grade");
String[] estatuses = request.getParameterValues("estatus");
int [] eidxs=new int[eidxs_s.length];
int [] deptnos=new int[deptnos_s.length];
for(int i=0; i< eidxs_s.length; i++){
	eidxs[i]=Integer.parseInt(eidxs_s[i]);
	deptnos[i]=Integer.parseInt(deptnos_s[i]);
}
int result=edao.empListUpdate(eidxs, deptnos, roles, grades, estatuses);
%>
<script>
alert('<%=result%>행 실행');
location.href='admin.jsp?pageInfo=3';
</script>