<%@page import = "java.sql.*" %>
<%
    String s1=request.getParameter("u1");
    String s2=request.getParameter("u2");
    String s3=request.getParameter("u3");
   if (s1 != null && s2 != null && s1.length() >= 4 && s2.length() >= 4) 
   {
    try{																																																
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        st.executeUpdate("insert into details values('"+s1+"','"+s2+"','"+s3+"')");
        con.close();
        response.sendRedirect("logindemo.jsp");
    }
    catch(Exception e)
    {
        out.println(e);
    }
   }
   else
   {
       %>
        <script>
            alert("Invalid UserName and Password");
        </script>
  <% }
%>   