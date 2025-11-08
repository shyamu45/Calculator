<%@page import = "java.sql.*" %>
<%
    String s1=request.getParameter("u1");
    try{																																																
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        int x=st.executeUpdate("delete from insdemo where u1='"+s1+"'");
        if(x!=0)response.sendRedirect("ShowAll.jsp");
        else out.println("invalid RNO.");
        con.close();
    }
    catch(Exception e)
    {
        out.println(e);
    }
%>   