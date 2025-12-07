clear; clc; close all;

%% --- 1. Load Data (โหลดข้อมูลการทดลองซ้ำ 4 รอบ) ---
% สมมติว่าเลือกเคส 250Hz มาแสดง (เพราะไฟล์ครบ)
% ถ้าจะเปลี่ยนเคส ให้แก้ชื่อไฟล์ตรงนี้ได้เลยครับ

run1 = loadFile('AccLossStep250_Speed_1.mat');
run2 = loadFile('AccLossStep250_Speed_2.mat');
run3 = loadFile('AccLossStep250_Speed_3.mat');
run4 = loadFile('AccLossStep250_Speed_4.mat');

%% --- 2. Plotting (พล็อตกราฟซ้อนกัน) ---
figure('Name', 'Repeatability Test', 'NumberTitle', 'off');
hold on;

% Run 1 (สีแดงเข้ม)
plot(run1.Time, run1.Data(:), 'r--', 'LineWidth', 2, 'DisplayName', 'Run 1');

% Run 2 (สีน้ำเงินเข้ม)
plot(run2.Time, run2.Data(:), 'b-', 'LineWidth', 1.5, 'DisplayName', 'Run 2');

% Run 3 (สีเขียวเข้ม)
plot(run3.Time, run3.Data(:), 'g-.', 'LineWidth', 1.5, 'DisplayName', 'Run 3');

% Run 4 (สีม่วง หรือ สีส้ม)
plot(run4.Time, run4.Data(:), 'm:', 'LineWidth', 2, 'DisplayName', 'Run 4');

hold off;

%% --- 3. Decoration ---
xlabel('Time (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Motor Angular Velocity (rad/s)', 'FontSize', 12, 'FontWeight', 'bold');

% ตั้งชื่อกราฟให้สื่อถึงการทำซ้ำ
title('Repeatability Test: Acceleration 250Hz/s', 'FontSize', 14);

grid on; grid minor;
legend('Location', 'bestoutside');

% (Optional) ถ้ากราฟยาวไม่เท่ากัน อาจจะ Fix แกน X
% xlim([0, 35]); 

%% --- Helper Function ---
function data = loadFile(filename)
    try
        temp = load(filename);
        field_names = fieldnames(temp);
        data = temp.(field_names{1});
    catch
        error(['หาไฟล์ ' filename ' ไม่เจอ! กรุณาเช็คว่าไฟล์อยู่ใน Folder เดียวกันหรือไม่']);
    end
end