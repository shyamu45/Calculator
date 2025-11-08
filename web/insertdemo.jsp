<html>
<head>
<link rel = "stylesheet" href="abc.css">
</head>
<body>
<%@include file="menudemo2.jsp"%>
<div id="mydata">
<center>
<form action="insertdemo1.jsp">
<table cellpadding="12px">
<tr>
<td>Enter RNO.</td>
<td><input type="text" name="u1" class="t1" placeholder="Enter Name"></td>
</tr>
<tr>
<td>Enter Name</td>
<td><input type="password" name="u2" class="t1" placeholder="Enter Pass"></td>
</tr>
<tr>
<td>Enter PHY</td>
<td><input type="text" name="u3" class="t1" placeholder="Enter CN"></td>
</tr>
<tr>
<tr>
<td>Enter CHE</td>
<td><input type="text" name="u4" class="t1" placeholder="Enter CN"></td>
</tr>
<tr>
<tr>
<td>Enter MATHS</td>
<td><input type="text" name="u5" class="t1" placeholder="Enter CN"></td>
</tr>
<tr>
<th colspan="2"><input type="submit" class="b1" value="Insert"></th>
</tr>
</table>
</form>
</center>
</div>
</body>
</html>