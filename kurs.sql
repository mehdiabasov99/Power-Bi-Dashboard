-- Tələbələr cədvəlinin yaradılması
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    university VARCHAR(100) NOT NULL,
    age INT NOT NULL
);

-- Kurslar cədvəlinin yaradılması
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    format VARCHAR(30) NOT NULL,
    duration_months INT NOT NULL,
    price_azn DECIMAL(8, 2) NOT NULL
);

-- Qeydiyyatlar cədvəlinin yaradılması
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    rating INT,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Tələbə məlumatlarının əlavə edilməsi
INSERT INTO students (student_id, full_name, city, university, age) VALUES
(1, 'Elvin Məmmədov', 'Bakı', 'ADA Universiteti', 20),
(2, 'Aysel Əliyeva', 'Bakı', 'UNEC', 19),
(3, 'Rəşad Həsənov', 'Gəncə', 'ADAU', 21),
(4, 'Nigar Quliyeva', 'Bakı', 'BDU', 20),
(5, 'Tural Hüseynov', 'Sumqayıt', 'SDU', 22),
(6, 'Ləman İsmayılova', 'Bakı', 'BANM', 19),
(7, 'Kamran Rzayev', 'Bakı', 'AzTU', 21),
(8, 'Səbinə Kərimova', 'Lənkəran', 'LDU', 20),
(9, 'Orxan Nəbiyev', 'Bakı', 'ADNSU', 22),
(10, 'Zəhra Cəfərova', 'Sumqayıt', 'UNEC', 18),
(11, 'Fərid Əhmədov', 'Bakı', 'BMU', 21),
(12, 'Günay Vəliyeva', 'Gəncə', 'GDU', 20),
(13, 'Emin Mustafayev', 'Bakı', 'ADA Universiteti', 23),
(14, 'Nərmin Babayeva', 'Bakı', 'BDU', 19),
(15, 'Murad Qasımov', 'Mingəçevir', 'MDU', 21),
(16, 'Aytən Süleymanova', 'Bakı', 'UNEC', 20),
(17, 'Cavid Tağıyev', 'Bakı', 'BANM', 22),
(18, 'Şəbnəm Orucova', 'Şəki', 'ADPU', 19),
(19, 'Vüsal Şirinov', 'Bakı', 'AzTU', 24),
(20, 'Dilarə Ələkbərova', 'Sumqayıt', 'SDU', 20);

-- Kurs məlumatlarının əlavə edilməsi
INSERT INTO courses (course_id, course_name, category, format, duration_months, price_azn) VALUES
(101, 'Data Analitika və SQL', 'IT və Proqramlaşdırma', 'Onlayn', 4, 450.00),
(102, 'Python ilə Proqramlaşdırma', 'IT və Proqramlaşdırma', 'Hibrid', 5, 550.00),
(103, 'Frontend Web Development', 'IT və Proqramlaşdırma', 'Əyani', 6, 650.00),
(104, 'IELTS Hazırlıq Proqramı', 'Xarici Dillər', 'Əyani', 3, 360.00),
(105, 'Ümumi İngilis Dili (B1-B2)', 'Xarici Dillər', 'Onlayn', 4, 280.00),
(106, 'UX/UI Dizayn Əsasları', 'Dizayn', 'Hibrid', 4, 500.00),
(107, 'Qrafik Dizayn (Adobe)', 'Dizayn', 'Əyani', 3, 390.00),
(108, 'Rəqəmsal Marketinq və SMM', 'Biznes və Marketinq', 'Onlayn', 2, 300.00),
(109, 'Maliyyə və Mühasibatlıq (1C)', 'Biznes və Marketinq', 'Əyani', 3, 350.00),
(110, 'Layihələrin İdarə Edilməsi', 'Biznes və Marketinq', 'Onlayn', 2, 320.00);

-- Qeydiyyat məlumatlarının əlavə edilməsi
INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, rating, status) VALUES
(1001, 1, 101, '2026-01-12', 5, 'Tamamlanıb'),
(1002, 2, 104, '2026-01-15', 5, 'Tamamlanıb'),
(1003, 3, 105, '2026-01-18', 4, 'Tamamlanıb'),
(1004, 4, 101, '2026-01-22', 5, 'Tamamlanıb'),
(1005, 5, 102, '2026-02-03', 4, 'Tamamlanıb'),
(1006, 6, 101, '2026-02-10', 5, 'Tamamlanıb'),
(1007, 7, 103, '2026-02-14', 4, 'Davam edir'),
(1008, 8, 108, '2026-02-19', 5, 'Tamamlanıb'),
(1009, 9, 102, '2026-03-02', 5, 'Tamamlanıb'),
(1010, 10, 104, '2026-03-08', 4, 'Tamamlanıb'),
(1011, 11, 106, '2026-03-15', 5, 'Davam edir'),
(1012, 12, 105, '2026-03-21', 4, 'Tamamlanıb'),
(1013, 13, 101, '2026-04-04', 5, 'Tamamlanıb'),
(1014, 14, 107, '2026-04-11', 3, 'Ləğv edilib'),
(1015, 15, 108, '2026-04-17', 4, 'Tamamlanıb'),
(1016, 16, 109, '2026-05-05', 5, 'Tamamlanıb'),
(1017, 17, 101, '2026-05-12', 5, 'Tamamlanıb'),
(1018, 18, 105, '2026-05-20', 4, 'Davam edir'),
(1019, 19, 103, '2026-06-03', 5, 'Davam edir'),
(1020, 20, 104, '2026-06-14', 5, 'Tamamlanıb'),
(1021, 1, 104, '2026-06-25', 5, 'Tamamlanıb'),
(1022, 2, 101, '2026-07-08', 4, 'Davam edir'),
(1023, 4, 106, '2026-07-19', 5, 'Davam edir'),
(1024, 6, 102, '2026-08-09', 5, 'Davam edir'),
(1025, 7, 101, '2026-08-22', 4, 'Davam edir'),
(1026, 9, 110, '2026-09-04', 4, 'Tamamlanıb'),
(1027, 11, 102, '2026-09-16', 5, 'Davam edir'),
(1028, 13, 110, '2026-10-01', 5, 'Davam edir'),
(1029, 16, 104, '2026-10-15', 4, 'Davam edir'),
(1030, 17, 106, '2026-11-02', NULL, 'Davam edir');

-- 1. Ümumi qeydiyyat, unikal tələbə və kurs sayının hesablanması
SELECT 
    COUNT(enrollment_id) AS umumi_qeydiyyat,
    COUNT(DISTINCT student_id) AS unikal_telebe_sayi,
    COUNT(DISTINCT course_id) AS secilen_kurs_sayi
FROM enrollments;

-- 2. Kateqoriyalar üzrə qeydiyyat sayı və ümumi gəlir statistikası
SELECT 
    c.category,
    COUNT(e.enrollment_id) AS qeydiyyat_sayi,
    SUM(c.price_azn) AS umumi_mebleg_azn
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.status <> 'Ləğv edilib'
GROUP BY c.category
ORDER BY qeydiyyat_sayi DESC;

-- 3. Tələbələr tərəfindən ən çox seçilən kursların sıralaması
SELECT 
    c.course_name,
    c.category,
    COUNT(e.enrollment_id) AS secilme_sayi
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.category
ORDER BY secilme_sayi DESC;

-- 4. Hər bir kurs üzrə orta qiymət və orta tələbə yaşı
SELECT 
    c.course_name,
    ROUND(AVG(c.price_azn), 2) AS orta_qiymet_azn,
    ROUND(AVG(s.age), 1) AS orta_telebe_yasi
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id
GROUP BY c.course_id, c.course_name
ORDER BY orta_telebe_yasi DESC;

-- 5. Ən bahalı və ən ucuz kursların göstəriciləri
SELECT 
    MIN(price_azn) AS en_ucuz_kurs_azn,
    MAX(price_azn) AS en_bahali_kurs_azn,
    ROUND(AVG(price_azn), 2) AS butun_kurslarin_orta_qiymeti
FROM courses;

-- 6. 2026-cı ilin ikinci yarısında (iyul-dekabr) edilən qeydiyyatların analizi
SELECT 
    e.enrollment_id,
    s.full_name,
    c.course_name,
    e.enrollment_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.enrollment_date BETWEEN '2026-07-01' AND '2026-12-31'
ORDER BY e.enrollment_date ASC;

-- 7. Tədris formatına (Onlayn, Əyani, Hibrid) görə tələbə seçimlərinin müqayisəsi
SELECT 
    c.format,
    COUNT(e.enrollment_id) AS telebe_sayi,
    ROUND(AVG(e.rating), 2) AS orta_memnuniyyet_bali
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.rating IS NOT NULL
GROUP BY c.format
ORDER BY telebe_sayi DESC;

-- 8. Orta kurs qiymətindən baha olan kursları seçən Bakı tələbələri (Subquery)
SELECT DISTINCT 
    s.full_name,
    s.university,
    c.course_name,
    c.price_azn
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE s.city = 'Bakı'
  AND c.price_azn > (SELECT AVG(price_azn) FROM courses)
ORDER BY c.price_azn DESC;
