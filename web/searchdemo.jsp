<%@ page import="java.sql.*" %>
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
                            <table cellpadding="12px">
                                <tr><td>RNO.</td><td><%= rs.getString(1) %></td></tr>
                                <tr><td>Name</td><td><%= rs.getString(2) %></td></tr>
                                <tr><td>Phy</td><td><%= rs.getString(3) %></td></tr>
                                <tr><td>Che</td><td><%= rs.getString(4) %></td></tr>
                                <tr><td>Maths</td><td><%= rs.getString(5) %></td></tr>
                            </table>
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
