<%@page import = "java.sql.*" %>
<%
    String s1=request.getParameter("u1");
    String s2=request.getParameter("u2");
    String s3=request.getParameter("u3");
    String s4=request.getParameter("u4");
    String s5=request.getParameter("u5");
    try{																																																
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        st.executeUpdate("insert into insdemo values('"+s1+"','"+s2+"','"+s3+"','"+s4+"','"+s5+"')");
        con.close();
        response.sendRedirect("ShowAll.jsp");
    }
    catch(Exception e)
    {
        out.println(e);
    }
%>   