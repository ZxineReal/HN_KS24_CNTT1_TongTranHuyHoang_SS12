use StudentDB;

-- Câu 1:  Tạo View View_StudentBasic hiển thị: StudentID, FullName , DeptName. Sau đó truy vấn toàn bộ View_StudentBasic;
create view View_StudentBasic as
select s.StudentID, s.FullName, d.DeptName
from Student s
join Department d on d.DeptID = s.DeptID;

select * from View_StudentBasic;

-- Câu 2: Tạo Regular Index cho cột FullName của bảng Student.
create index idx_fullname on Student(FullName);

-- Câu 3: Viết Stored Procedure GetStudentsIT
-- Không có tham số
-- Chức năng: hiển thị toàn bộ sinh viên thuộc khoa Information Technology trong bảng Student + DeptName từ bảng Department.
-- Gọi đến procedue GetStudentsIT.
delimiter //

create procedure GetStudentsIT()
begin
select * from Student 
where DeptID = 'IT';
end //
delimiter ;

call GetStudentsIT();

-- Câu 4: 
-- a)Tạo View View_StudentCountByDept hiển thị: DeptName, TotalStudents (số sinh viên mỗi khoa).

create view View_StudentCountByDept as 
select d.DeptName, count(s.StudentID) as TotalStudents from Department d
join Student s on d.DeptID = s.DeptID
group by d.DeptID;

-- b)Từ View trên, viết truy vấn hiển thị khoa có nhiều sinh viên nhất.
select * from View_StudentCountByDept
where TotalStudents = (select max(TotalStudents) from View_StudentCountByDept);

-- Câu 5:Viết Stored Procedure GetTopScoreStudent
-- Tham số: IN p_CourseID
-- Chức năng: Hiển thị sinh viên có điểm cao nhất trong môn học được truyền vào. 

delimiter //

create procedure GetTopScoreStudent(
in p_CourseID char(6)
)
begin
select * from Student where StudentID =
(select StudentID from Enrollment where score =
(select max(Score) from Enrollment
where CourseID = p_CourseID) and CourseID = p_CourseID);
end //

delimiter ;

-- b) Gọi thủ tục trên để tìm sinh viên có điểm cao nhất môn Database Systems (C00001).
call GetTopScoreStudent('C00001');

/*
Bài 6: 
Nhà trường muốn quản lý việc cập nhật điểm cho môn
 Database Systems (C00001) theo quy tắc:
Chỉ cho phép cập nhật điểm cho sinh viên thuộc khoa IT.

Nếu điểm mới > 10 → tự động gán = 10.

Việc cập nhật phải thực hiện thông qua Stored Procedure.

Dữ liệu cập nhật phải đảm bảo không vi phạm điều kiện của View.
Yêu cầu thực hiện: 
a) – Tạo VIEW
Tạo View View_IT_Enrollment_DB
Hiển thị các sinh viên:
Thuộc khoa IT
Đăng ký môn C00001
View phải có WITH CHECK OPTION.
b)Viết Stored Procedure UpdateScore_IT_DB
Tham số:
IN p_StudentID
INOUT p_NewScore
Xử lý:
Nếu p_NewScore > 10 → gán lại = 10
Cập nhật điểm thông qua View View_IT_Enrollment_DB.
c) GỌI THỦ TỤC
viết lệnh CALL để kiểm tra thủ tục:
Yêu cầu:
Khai báo biến để nhận giá trị INOUT.
Gọi thủ tục để cập nhật điểm cho một sinh viên bất kỳ thuộc khoa IT.
Sau khi gọi:
Hiển thị lại giá trị điểm mới.
Kiểm tra dữ liệu trong View View_IT_Enrollment_DB.

*/

create view View_IT_Enrollment_DB as
select * from Student 
where DeptID = 'IT'
and StudentID in (select StudentID from Enrollment where CourseID = 'C00001')
with check option;



