<%@ page import="java.sql.*" %>
<%
    String s2=request.getParameter("b2");
    if(s2!=null)
    {
        String s21=request.getParameter("n1");
        String s22=request.getParameter("n2");
        String s23=request.getParameter("n3");
        String s24=request.getParameter("n4");
        String s25=request.getParameter("n5");
        try{																																																	
		Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shyamu52?useSSL=false","root","shyamu@cm45");
        Statement st = con.createStatement();
        int x=st.executeUpdate("update insDemo set u2='"+s22+"',u3='"+s23+"',u4='"+s24+"',u5='"+s25+"' where u1='"+s21+"'");
	if(x!=0) response.sendRedirect("ShowAll.jsp");
        else out.println("<p style='color:red;'>Invalid RNO.</p>");	
        con.close();
		}
			catch(Exception e)
		{
			out.println(e);
		}
    }
%>
<html>
<head>
    <link rel="stylesheet" href="abc.css"/>
</head>
<body>
    <%@ include file="menudemo2.jsp" %>
    <div id="mydata">
        <center>
            <form action="">
                <table cellpadding="12px">
                    <tr>
                        <td>Enter RNO.</td>
                        <td><input type="text" name="u1" class="t1" placeholder="Enter RNO."></td>
                    </tr>
                    <tr>
                        <th colspan="2"><input type="submit" name="b1" class="b1" value="Search"></th>
                    </tr>
                </table>
            </form>

            <%
                String s1 = request.getParameter("b1");
                if (s1 != null) {
                    String s11 = request.getParameter("u1");

                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/shyamu52?allowPublicKeyRetrieval=true&useSSL=false",
                            "root", "shyamu@cm45"
                        );

                        Statement st = con.createStatement();
                        ResultSet rs=st.executeQuery("select * from insdemo where u1='"+s11+"'");
                        if (rs.next()) {
            %>
            <form action="updatedemo.jsp">
                            <table cellpadding="12px">
                                <tr><td>RNO.</td><td><input type="text" value=<%= rs.getString(1) %> name="n1"</td></tr>
                                <tr><td>Name</td><td><input type="text" value=<%= rs.getString(2) %> name="n2"</td></tr>
                                <tr><td>Phy</td><td><input type="text" value=<%= rs.getString(3) %> name="n3"</td></tr>
                                <tr><td>Che</td><td><input type="text" value=<%= rs.getString(4) %> name="n4"</td></tr>
                                <tr><td>Maths</td><td><input type="text" value=<%= rs.getString(5) %> name="n5"</td></tr>
                                <tr><th colspan="2"><input type="submit" name="b2" class="b1" value="Update"></th></tr>
                            </table>
                                </form>
            <%
                        } else {
                            out.println("<p style='color:red;'>Invalid RNO.</p>");
                        }

                        con.close();
                    } catch (Exception e) {
                        out.println(e);
                    }
                }
            %>
        </center>
    </div>
</body>
</html>
