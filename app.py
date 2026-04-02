from bottle import *
from sqlite3 import *

# Step 1: Setup DB
def set_up():
    con = connect("student.db")
    sql = '''CREATE TABLE IF NOT EXISTS student (
                rno INTEGER PRIMARY KEY,
                name TEXT,
                s1 INTEGER,
                s2 INTEGER,
                s3 INTEGER)'''
    con.execute(sql)
    con.commit()
    con.close()

set_up()

app = Bottle()

# Step 2: Home
@app.route("/")
def home():
    return template("home", msg="")  # Pass empty message by default

# Step 3: Add Student
@app.route("/add", method=["GET", "POST"])
def add():
    if request.method == "POST":
        try:
            rno = int(request.forms.get("rno"))
            name = request.forms.get("name")
            s1 = int(request.forms.get("s1"))
            s2 = int(request.forms.get("s2"))
            s3 = int(request.forms.get("s3"))

            con = connect("student.db")
            cur = con.cursor()
            cur.execute("INSERT INTO student VALUES (?, ?, ?, ?, ?)", (rno, name, s1, s2, s3))
            con.commit()
            con.close()
            return template("add", msg="Student added successfully!")
        except Exception as e:
            return template("add", msg="Error: " + str(e))
    return template("add", msg="")

# Step 4: View Students
@app.route("/view")
def view():
    con = connect("student.db")
    cur = con.cursor()
    cur.execute("SELECT * FROM student")
    rows = cur.fetchall()
    con.close()
    return template("view", rows=rows)

# Step 5: Update Student
@app.route("/update", method=["GET", "POST"])
def update():
    if request.method == "POST":
        try:
            rno = int(request.forms.get("rno"))
            name = request.forms.get("name")
            s1 = int(request.forms.get("s1"))
            s2 = int(request.forms.get("s2"))
            s3 = int(request.forms.get("s3"))

            con = connect("student.db")
            cur = con.cursor()
            cur.execute("UPDATE student SET name=?, s1=?, s2=?, s3=? WHERE rno=?", (name, s1, s2, s3, rno))
            con.commit()
            con.close()
            return template("update", msg="Student record updated!")
        except Exception as e:
            return template("update", msg="Error: " + str(e))
    return template("update", msg="")

# Step 6: Delete Student
@app.route("/delete", method=["GET", "POST"])
def delete():
    if request.method == "POST":
        try:
            rno = int(request.forms.get("rno"))
            con = connect("student.db")
            cur = con.cursor()
            cur.execute("DELETE FROM student WHERE rno=?", (rno,))
            con.commit()
            con.close()
            return template("delete", msg="Student deleted successfully!")
        except Exception as e:
            return template("delete", msg="Error: " + str(e))
    return template("delete", msg="")

# Step 7: Run App
run(app, host="localhost", port=8080, debug=True, reloader=True)
