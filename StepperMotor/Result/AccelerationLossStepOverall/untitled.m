clear; clc; close all;

%% --- 1. Load Data ---
% โหลดข้อมูล (ชื่อไฟล์ตามที่คุณตั้ง)
freq_250   = loadFile('AccLossStep250_Feq_2.mat');
speed_250  = loadFile('AccLossStep250_Speed_2.mat');

freq_500   = loadFile('AccLossStep500_Feq_2.mat');
speed_500  = loadFile('AccLossStep500_Speed_2.mat');

freq_1000  = loadFile('AccLossStep1000_Feq_2.mat');
speed_1000 = loadFile('AccLossStep1000_Speed_2.mat');

%% --- 2. Plotting Velocity vs TIME ---
figure('Name', 'Acceleration Comparison', 'NumberTitle', 'off');
hold on;

% *** หัวใจสำคัญ: แกน X ใช้ .Time ของตัวแปร Speed ครับ ***

% 1. Low Acceleration (250Hz/10s) - สีแดง
% ใช้ speed_250.Time เป็นแกน X เพื่อดูเทียบกับเวลา
plot(speed_250.Time, speed_250.Data(:), 'r', 'LineWidth', 2, 'DisplayName', 'Accel: 250Hz/s');

% 2. Medium Acceleration (500Hz/10s) - สีเขียว
plot(speed_500.Time, speed_500.Data(:), 'g', 'LineWidth', 2, 'DisplayName', 'Accel: 500Hz/s');

% 3. High Acceleration (1000Hz/10s) - สีน้ำเงิน
plot(speed_1000.Time, speed_1000.Data(:), 'b', 'LineWidth', 2, 'DisplayName', 'Accel: 1000Hz/s');

hold off;

%% --- 3. Decoration ---
% เปลี่ยนชื่อแกน X เป็น Time (s)
xlabel('Time (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Motor Angular Velocity (rad/s)', 'FontSize', 12, 'FontWeight', 'bold');

title('Effect of Acceleration on Stepper Motor Performance in Full Step Mode', 'FontSize', 14);
grid on; grid minor;
legend('Location', 'bestoutside');

% (Optional) ถ้ากราฟเริ่มไม่พร้อมกัน หรืออยากซูมดูช่วงแรก ให้ใช้ xlim
% xlim([0, 20]); 

%% --- Helper Function ---
function data = loadFile(filename)
    temp = load(filename);
    field_names = fieldnames(temp);
    data = temp.(field_names{1});
end