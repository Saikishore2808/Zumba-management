<!DOCTYPE html>
<html>
<head>
    <title>Add Client</title>
</head>
<body>

<h2>Add Client</h2>

<form action="addClient" method="post">

    Name:
    <input type="text" name="name" required />
    <br><br>

    Email:
    <input type="email" name="email" required />
    <br><br>

    Phone:
    <input type="text" name="phone"
           pattern="[0-9]{10}"
           title="Enter 10 digit phone number"
           required />
    <br><br>

    <input type="submit" value="Add Client" />

</form>

</body>
</html>
