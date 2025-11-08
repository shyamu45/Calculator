<%@page import = "java.sql.*" %>
<%
    try{																																																
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        ResultSet rs=st.executeQuery("select * from insdemo");
        %>
        <html>
            <head>
               <link rel="stylesheet" href="abc.css"/>
            </head>
            <body>
                <%@include file="menudemo2.jsp"%>
                <div id="mydata">
                    <center>
                        <table cellpadding="12">
                            <tr>
                                <td> RNO. </td>
                                <td> Name </td>
                                <td> Physics </td>
                                <td> Chemistry </td>
                                <td> Maths </td>
                            </tr>
        <%
        while(rs.next())
        {
            %>
            <tr>
                <td><%=rs.getString(1)%></td>
                <td><%=rs.getString(2)%></td>
                <td><%=rs.getString(3)%></td>
                <td><%=rs.getString(4)%></td>
                <td><%=rs.getString(5)%></td>
            </tr>
            <%
        }
        %>
        </table>
        </center>
        <%
        con.close();
    }
    catch(Exception e)
    {
        out.println(e);
    }
%>
</div>
</body>
</html>