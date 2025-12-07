clear; clc; close all;

%% --- 1. Load Data (โหลดข้อมูลทุกโหมด) ---
% หมายเหตุ: ฟังก์ชัน loadFile ดึงข้อมูลตัวแรกจากไฟล์ .mat (ดูด้านล่างสุด)

% 1. Full Step
freq_full   = loadFile('FullStepFeqSpeed_Feq_2.mat');
speed_full  = loadFile('FullStepFeqSpeed_Speed_2.mat');

% 2. Half Step
freq_half   = loadFile('HalfStepFeqSpeed_Feq_1.mat');
speed_half  = loadFile('HalfStepFeqSpeed_Speed_1.mat');

% 3. 1/4 Step
freq_1_4    = loadFile('1_4StepFeqSpeed__Feq_1.mat');
speed_1_4   = loadFile('1_4StepFeqSpeed__Speed_1.mat');

% 4. 1/8 Step
freq_1_8    = loadFile('1_8StepFeqSpeed__Feq_1.mat');
speed_1_8   = loadFile('1_8StepFeqSpeed__Speed_1.mat');

% 5. 1/16 Step
freq_1_16   = loadFile('1_16StepFeqSpeed__Feq_1.mat');
speed_1_16  = loadFile('1_16StepFeqSpeed__Speed_1.mat');

% 6. 1/32 Step
freq_1_32   = loadFile('1_32StepFeqSpeed__Feq_1.mat');
speed_1_32  = loadFile('1_32StepFeqSpeed__Speed_1.mat');


f_blue = freq_1_4.Data(:);   
s_blue = speed_1_4.Data(:); 


last_freq_val1 = f_blue(end);

% ่
f_blue = [f_blue; last_freq_val1 + 100];  
s_blue = [s_blue; 0]; 
f_black = freq_1_32.Data(:);   
s_black = speed_1_32.Data(:); 


last_freq_val = f_black(end);

% ่
f_black = [f_black; last_freq_val + 100];  
s_black = [s_black; 0];                    
%% --- 2. Plotting (พล็อตกราฟ) ---
figure('Name', 'Stepper Motor Modes Comparison', 'NumberTitle', 'off');
hold on;

% รูปแบบคำสั่งคือ: plot(ค่าแกน X, ค่าแกน Y, ...)
% ดังนั้นเราจะใส่ plot(Frequency, Speed) เพื่อให้ Velocity เป็นแกน Y

% Full Step (สีแดง)
plot(freq_full.Data(:), speed_full.Data(:), 'b', 'LineWidth', 2, 'DisplayName', 'Full Step');

% Half Step (สีเขียว)
plot(freq_half.Data(:), speed_half.Data(:), 'g', 'LineWidth', 2, 'DisplayName', 'Half Step');

% 1/4 Step (สีน้ำเงิน)
plot(f_blue, s_blue, 'r', 'LineWidth', 1.5, 'DisplayName', '1/4 Step');

% 1/8 Step (สีฟ้า Cyan)
plot(freq_1_8.Data(:), speed_1_8.Data(:), 'c', 'LineWidth', 1.5, 'DisplayName', '1/8 Step');

% 1/16 Step (สีม่วง Magenta)
plot(freq_1_16.Data(:), speed_1_16.Data(:), 'm', 'LineWidth', 1.5, 'DisplayName', '1/16 Step');

% 1/32 Step (สีดำ)
plot(f_black, s_black, 'k', 'LineWidth', 1.5, 'DisplayName', '1/32 Step');

hold off;

%% --- 3. Decoration (แก้ไขชื่อแกนให้ตรงกัน) ---
xlabel('Input Frequency (Hz)', 'FontSize', 12, 'FontWeight', 'bold');          % แกน X เป็น Hz
ylabel('Motor Angular Velocity (rad/s)', 'FontSize', 12, 'FontWeight', 'bold'); % แกน Y เป็น Speed

title('Angular Velocity vs Frequency across Stepper Drive Modes', 'FontSize', 14);
grid on; grid minor;
legend('Location', 'bestoutside');

%% --- Helper Function ---
function data = loadFile(filename)
    temp = load(filename);
    field_names = fieldnames(temp);
    data = temp.(field_names{1});
end