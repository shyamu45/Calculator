<%@page import = "java.sql.*" %>
<%
    String s1=request.getParameter("u1");
    String s2=request.getParameter("u2");
    try{																																																
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        ResultSet rs=st.executeQuery("select * from details where u1='"+s1+"' AND u2='"+s2+"'");
        if(rs.next())
        {
        response.sendRedirect("menudemo.jsp");
        }
        else
        {
            response.sendRedirect("logindemo.jsp?s1=invalid username and password");
        }
    }
    catch(Exception e)
    {
        out.println(e);
    }
%>   