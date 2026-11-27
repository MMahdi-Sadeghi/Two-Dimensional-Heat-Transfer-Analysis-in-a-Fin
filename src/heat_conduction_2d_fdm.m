
% معرفی و جاگذاری برخی خواص و هندسه سیستم در متغیرها

global Rb Rc R3 tb Hc tt Z_total Kf nu Pr A1 A2 A3 A4 A5 A6 A_total k rho Cp alpha Tinit Tinf Qin dr dz
k = 205;
rho = 2700;
Cp = 900;
alpha = k / (rho * Cp);
Rb = 0.2 ; Rc = 0.03 ; R3 = 0.1;
tb = 0.1 ; Hc = 0.2 ; tt = 0.05; Z_total = tb + Hc + tt;
Tinit = 10 ; Tinf = 40;
Qin = 5000 ; Vair = 1;
A1 = 2 * pi * Rb * tb;                       % مساحت دیواره جانبی دیسک پایین
A2 = pi * (Rb ^ 2 - Rc ^ 2);                 % مساحت پله بالایی دیسک پایین
A3 = 2 * pi * Rc * Hc;                       %مساحت جانبی استوانه میانی
A4 = pi * (R3 ^ 2 - Rc ^ 2);                 % مساحت پله زیرین دیسک بالا
A5 = 2 * (pi * R3) * tt;                     % مساحت جانبی دیسک بالایی
A6 = pi * (R3 ^ 2);                          % مساحت سطح بالای دیسک بالا
A_total = A1 + A2 + A3 + A4 + A5 + A6;

Pr = 0.708 ; Kf = 0.02624 ; nu = 15.69 / 1000000;  % خواص هوه در دمای فیلم ۲۵ درجه سانتی گراد

dr = 0.005;dz = 0.005;                             % مشخص کردن گام زمانی مناسب
dt_max = (dr ^ 2) / (4 * alpha);
dt = 0.05;
t_final = 600;




% فراخوانی و حل سوال ۲
%{
t_req = [30, 60, 120, 300, 600];
[T_saved, T_centers, r, z] = calc_temp(Vair, t_final, t_req);
r_full = [-fliplr(r(2:end)), r];                       %ایجاد شبکه متقارن و کامل برای رسم
[R_mesh, Z_mesh] = meshgrid(r_full, z);
for img = 1:length(t_req)
    T_half = T_saved{img};
    T_full = [fliplr(T_half(:, 2:end)), T_half];
    T_min = min(T_full(~isnan(T_full)));
    T_max = max(T_full(~isnan(T_full)));
    tol = 1e-4;
    idx_max = find(abs(T_full - T_max) <= tol); 
    idx_min = find(abs(T_full - T_min) <= tol);
    r_max = R_mesh(idx_max); z_max = Z_mesh(idx_max);
    r_min = R_mesh(idx_min); z_min = Z_mesh(idx_min);
    figure('Name', ['t = ', num2str(t_req(img)), ' s'], 'Color', 'w', 'Position', [150, 100, 700, 700]);
    contourf(R_mesh, Z_mesh, T_full, 100, 'LineColor', 'none');
    colormap('turbo');
    caxis([T_min, T_max]);
    cb = colorbar;
    cb.Ticks = linspace(T_min, T_max, 10);
    max_coords_str = sprintf('(%.3f, %.3f)   ', [r_max(:), z_max(:)]');
    min_coords_str = sprintf('(%.3f, %.3f)   ', [r_min(:), z_min(:)]');
    line1 = ['t = ', num2str(t_req(img)), ' s'];
    line2 = ['Max: ', num2str(T_max, '%.4f'), ' ^\circC  at  ', max_coords_str];
    line3 = ['Min: ', num2str(T_min, '%.4f'), ' ^\circC  at  ', min_coords_str];
    title({line1, line2, line3}, 'FontWeight', 'bold', 'FontSize', 7);
    xlabel('r (m)', 'FontWeight','bold');
    ylabel('z (m)', 'FontWeight','bold');
    axis equal;
    axis tight;
end
%}



%فراخوانی و حل سوال ۳
%{
[~, T_centers, ~, ~] = calc_temp(Vair, t_final, t_final);
time_vector = (1:size(T_centers, 2)) * dt;
figure('Name', 'سوال ۳ - تغییرات دما با زمان', 'Color', 'w', 'Position', [200, 200, 800, 500]);
plot(time_vector, T_centers(1, :), 'r', 'LineWidth', 2);
hold on;
plot(time_vector, T_centers(2, :), 'g', 'LineWidth', 2);
plot(time_vector, T_centers(3, :), 'b', 'LineWidth', 2);
t_end = time_vector(end);
text(t_end, T_centers(1, end), sprintf('%.4f ^\\circC ', T_centers(1, end)), 'Color', 'r', 'FontWeight', 'bold', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(t_end, T_centers(2, end), sprintf('%.4f ^\\circC ', T_centers(2, end)), 'Color', 'g', 'FontWeight', 'bold', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(t_end, T_centers(3, end), sprintf('%.4f ^\\circC ', T_centers(3, end)), 'Color', 'b', 'FontWeight', 'bold', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
title('تغییرات دمای مراکز قطعه بر حسب زمان', 'FontWeight', 'bold');
xlabel('زمان (s)', 'FontWeight', 'bold');
ylabel('دما (^\circC)', 'FontWeight', 'bold');
legend('مرکز دیسک پایین', 'مرکز استوانه', 'مرکز دیسک بالایی', 'Location', 'best');
grid on;
%}



% فراخوانی و حل سوال ۴
%{
V = 1:0.2:20;
T_top = zeros(1, length(V));
H_values = zeros(length(V), 6);
for i = 1:length(V)
    [~, T_centers, ~, ~] = calc_temp(V(i), t_final, t_final);
    T_top(i) = T_centers(3, end);
    H_values(i, :) = calc_h(V(i));
end
figure('Name', 'اثر سرعت هوا ', 'Color', 'w', 'Position', [200, 200, 800, 500]);
plot(V, T_top, 'b', 'LineWidth', 2);
hold on;
V_start = V(1);
V_end = V(end);
text(V_start, T_top(1), sprintf('%.4f ^\\circC ', T_top(1)), 'Color', 'r', 'FontWeight', 'bold', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'left');
text(V_end, T_top(end), sprintf('%.4f ^\\circC ', T_top(end)), 'Color', 'b', 'FontWeight', 'bold', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
title('تغییرات دمای مرکز دیسک بالایی بر حسب سرعت جریان هوا', 'FontWeight', 'bold');
xlabel('سرعت جریان هوا (m/s)', 'FontWeight', 'bold');
ylabel('دما (^\circC)', 'FontWeight', 'bold');
legend('مرکز دیسک بالایی', 'Location', 'best');
grid on;

disp('V(m/s)        h1        h2        h3        h4        h5        h6');
for i = 1:length(V)
    fprintf('%.1f         %.2f        %.2f        %.2f        %.2f        %.2f        %.2f\n', ...
            V(i), H_values(i,1), H_values(i,2), H_values(i,3), H_values(i,4), H_values(i,5), H_values(i,6));
end
%}


%فراخوانی و حل سوال ۵
%{
t_step = 10000;                    %تکرار حلقه برای یافتن شرایط استدی استیت
tol = 0.0001;
is_steady = false;
t_current = t_step;
[T_saved, ~, r, z] = calc_temp(Vair, t_step, t_step);
T_prev = T_saved{1};
while ~is_steady
    t_current = t_current + t_step;
    [T_saved, ~, ~, ~] = calc_temp(Vair, t_step, t_step, T_prev);
    T_curr = T_saved{1};
    max_diff = max(abs(T_curr(:) - T_prev(:)));
    if max_diff < tol
        is_steady = true;
        T_target = T_curr;
    else
        T_prev = T_curr;
    end
end
T_full = [fliplr(T_target(:, 2:end)), T_target];
r_full = [-fliplr(r(2:end)), r];
[R_mesh, Z_mesh] = meshgrid(r_full, z);
H = calc_h(Vair);              % محاسبه شار حرارتی سطوح جانبی درجهت شعاعی
nz = length(z);
q_r = zeros(1, nz);
for i = 1:nz
    valid_idx = find(~isnan(T_target(i, :)));
    if ~isempty(valid_idx)
        last_idx = valid_idx(end);
        T_surf = T_target(i, last_idx);
        if z(i) <= tb + 0.000001
            h_local = H(1);
        elseif z(i) <= tb + Hc + 0.000001
            h_local = H(3);
        else
            h_local = H(5);
        end
        q_r(i) = h_local * (T_surf - Tinf);
    end
end
T_min = min(T_full(~isnan(T_full)));
T_max = max(T_full(~isnan(T_full)));
tol_val = 0.0001;
idx_max = find(abs(T_full - T_max) <= tol_val);
idx_min = find(abs(T_full - T_min) <= tol_val);
r_max = R_mesh(idx_max); z_max = Z_mesh(idx_max);
r_min = R_mesh(idx_min); z_min = Z_mesh(idx_min);
figure('Name', 'سوال 5 - توزیع دمای حالت پایا (ترموگرافی)', 'Color', 'w', 'Position', [150, 100, 700, 700]);
contourf(R_mesh, Z_mesh, T_full, 100, 'LineColor', 'none');
colormap('turbo');
caxis([T_min, T_max]);
cb = colorbar;
cb.Ticks = linspace(T_min, T_max, 10);
max_coords_str = sprintf('(%.4f, %.4f)   ', [r_max(:), z_max(:)]');
min_coords_str = sprintf('(%.4f, %.4f)   ', [r_min(:), z_min(:)]');
line1 = ['حالت پایا (t = ', num2str(t_current), ' s)'];
line2 = ['Max: ', num2str(T_max, '%.4f'), ' ^\circC  at  ', max_coords_str];
line3 = ['Min: ', num2str(T_min, '%.4f'), ' ^\circC  at  ', min_coords_str];
title({line1, line2, line3}, 'FontWeight', 'bold', 'FontSize', 7);
xlabel('r (m)', 'FontWeight', 'bold');
ylabel('z (m)', 'FontWeight', 'bold');
axis equal;
axis tight;
figure('Name', 'سوال 5 - شار حرارتی شعاعی', 'Color', 'w', 'Position', [750, 100, 700, 500]);
plot(q_r, z, 'r', 'LineWidth', 2);
title('شار حرارتی در راستای شعاعی روی سطح جانبی', 'FontWeight', 'bold');
xlabel('شار حرارتی q''_r (W/m^2)', 'FontWeight', 'bold');
ylabel('z (m)', 'FontWeight', 'bold');
grid on;
%}



function Re = calc_Re(V, L, nu)                           %تابع محاسبه عدد رینولدز
Re = (V * L) / nu;
end



function Nu = calc_Nu_cross(Re, Pr)                       %تابع محاسبه عدد ناسلت جریان کراس فلو سطح جانبی دیسک ها و استوانه
C1 = 0.62 * (Re ^ 0.5) * (Pr ^ (1/3));
C2 = (1 + (0.4 / Pr) ^ (2 / 3)) ^ (1 / 4);
if Re > 20000 && Re < 400000
    C3 = (1 + (Re / 282000) ^ 0.5);
else
    C3 = (1 + (Re / 282000) ^ (5 / 8)) ^ (4 / 5);
end
Nu = 0.3 + (C1 / C2) * C3;
end




function Nu = calc_Nu_flat(Re, Pr)                         % محاسبه عدد ناسلت سطوح افقی که به صورت جریان ارام روی سطح افقس هستند
Nu = 0.664 * (Re ^ 0.5) * (Pr ^ (1/3));
end




function h_array = calc_h(v)                               % تابع محاسبه ضریب انتقال حرارت روی هر ۶ سطح

global Rb Rc R3 Kf nu Pr A1 A2 A3 A4 A5 A6 A_total

Re1 = calc_Re(v, 2 * Rb, nu);
Re2 = calc_Re(v, 2 * (Rb - Rc), nu);
Re3 = calc_Re(v, 2 * Rc, nu);
Re4 = calc_Re(v, 2 * (R3 - Rc), nu);
Re5 = calc_Re(v, 2 * R3, nu);
Re6 = calc_Re(v, 2 * R3, nu);

Nu1 = calc_Nu_cross(Re1, Pr);
Nu2 = calc_Nu_flat(Re2, Pr);
Nu3 = calc_Nu_cross(Re3, Pr);
Nu4 = calc_Nu_flat(Re4, Pr);
Nu5 = calc_Nu_cross(Re5, Pr);
Nu6 = calc_Nu_flat(Re6, Pr);

h1 = Nu1 * Kf / (2 * Rb);
h2 = Nu2 * Kf / (2 * (Rb - Rc));
h3 = Nu3 * Kf / (2 * Rc);
h4 = Nu4 * Kf / (2 * (R3 - Rc));
h5 = Nu5 * Kf / (2 * R3);
h6 = Nu6 * Kf / (2 * R3);

h_array = [h1, h2, h3, h4, h5, h6];
end





function [T_saved, T_centers, r, z] = calc_temp(Vair, t_final, t_req, T_start)
global Rb Rc R3 tb Hc tt Z_total Kf nu Pr A1 A2 A3 A4 A5 A6 A_total k rho Cp alpha Tinit Tinf Qin dr dz
Nr = round(Rb / dr) + 1;                       %ایجاد یک شبکه مکانی برای فهمیدن متلب 
Nz = round(Z_total / dz) + 1;
r = linspace(0, Rb, Nr);
z = linspace(0, Z_total, Nz);
z_tb = round(tb / dz) + 1;
z_Hc = round((tb + Hc) / dz) + 1;
r_Rc = round(Rc / dr) + 1;
r_R3 = round(R3 / dr) + 1;
if nargin < 4                                  % تعین متغیرهای ورودی و شرایط اولیه برای ادامه تابع
    T = ones(Nz, Nr) * Tinit;
else
    T = T_start;
end
T_new = T;
dt = 0.05;
Nt = round(t_final / dt);
req_steps = round(t_req / dt);
T_saved = {};
T_centers = zeros(3, Nt);
H = calc_h(Vair);
q_flux = Qin;
for t_step = 1:Nt                        %حلقه حرکت در زمان
    for i = 2 : z_tb - 1                 %نوشتن روش تفاضل محدود روی گره های داخلی
        for j = 2 : Nr - 1
            r_val = r(j);
            T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 );
        end
    end
    for i = z_tb : z_Hc
        for j = 2 : r_Rc - 1
            r_val = r(j);
            T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 );
        end
    end
    for i = z_Hc + 1 : Nz - 1
        for j = 2 : r_R3 - 1
            r_val = r(j);
            T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 );
        end
    end
    for i = 2 : Nz - 1           %شرط مرزی محور تقارن 
        T_new(i,1) = T(i,1) + alpha*dt*( 4*(T(i,2)-T(i,1))/dr^2 + (T(i+1,1)-2*T(i,1)+T(i-1,1))/dz^2 );
    end
    % شرط مرزی شار حرارتی ثابت کف قطعه
    T_new(1,1) = T(1,1) + alpha*dt*( 4*(T(1,2)-T(1,1))/dr^2 + 2*(T(2,1)-T(1,1))/dz^2 + 2*q_flux/(k*dz) );
    for j = 2 : Nr - 1
        r_val = r(j);
        T_new(1,j) = T(1,j) + alpha*dt*( (T(1,j+1)-2*T(1,j)+T(1,j-1))/dr^2 + (T(1,j+1)-T(1,j-1))/(2*r_val*dr) + 2*(T(2,j)-T(1,j))/dz^2 + 2*q_flux/(k*dz) );
    end
    j = Nr; r_val = r(j);
    T_new(1,j) = T(1,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(1,j-1)-T(1,j)) + 2*(T(2,j)-T(1,j))/dz^2 + 2*H(1)*(Tinf-T(1,j))/(k*dr) + 2*q_flux/(k*dz) );
    % موازنه انرژی روی دیواره های عمودی با حجم ۱/۲
    for i = 2 : z_tb - 1
        j = Nr; r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 + 2*H(1)*(Tinf-T(i,j))/(k*dr) );
    end
    for i = z_tb + 1 : z_Hc - 1
        j = r_Rc; r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 + 2*H(3)*(Tinf-T(i,j))/(k*dr) );
    end
    for i = z_Hc + 1 : Nz - 1
        j = r_R3; r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + (T(i+1,j)-2*T(i,j)+T(i-1,j))/dz^2 + 2*H(5)*(Tinf-T(i,j))/(k*dr) );
    end
    for j = r_Rc + 1 : Nr - 1
        i = z_tb; r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + 2*(T(i-1,j)-T(i,j))/dz^2 + 2*H(2)*(Tinf-T(i,j))/(k*dz) );
    end
    % موازنه انرژی دیواره های افقی مثل پله ها و سقف
    for j = r_Rc + 1 : r_R3 - 1
        i = z_Hc; r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + 2*(T(i+1,j)-T(i,j))/dz^2 + 2*H(4)*(Tinf-T(i,j))/(k*dz) );
    end
    i = Nz;
    T_new(i,1) = T(i,1) + alpha*dt*( 4*(T(i,2)-T(i,1))/dr^2 + 2*(T(i-1,1)-T(i,1))/dz^2 + 2*H(6)*(Tinf-T(i,1))/(k*dz) );
    for j = 2 : r_R3 - 1
        r_val = r(j);
        T_new(i,j) = T(i,j) + alpha*dt*( (T(i,j+1)-2*T(i,j)+T(i,j-1))/dr^2 + (T(i,j+1)-T(i,j-1))/(2*r_val*dr) + 2*(T(i-1,j)-T(i,j))/dz^2 + 2*H(6)*(Tinf-T(i,j))/(k*dz) );
    end
    % موازنه انرژی گوشه های بیرون محاط شده با هوا از دو طرف
    i = z_tb; j = Nr; r_val = r(j);
    T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + 2*(T(i-1,j)-T(i,j))/dz^2 + 2*H(1)*(Tinf-T(i,j))/(k*dr) + 2*H(2)*(Tinf-T(i,j))/(k*dz) );
    i = z_Hc; j = r_R3; r_val = r(j);
    T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + 2*(T(i+1,j)-T(i,j))/dz^2 + 2*H(5)*(Tinf-T(i,j))/(k*dr) + 2*H(4)*(Tinf-T(i,j))/(k*dz) );
    i = Nz; j = r_R3; r_val = r(j);
    T_new(i,j) = T(i,j) + alpha*dt*( (2*(r_val-dr/2)/(r_val*dr^2))*(T(i,j-1)-T(i,j)) + 2*(T(i-1,j)-T(i,j))/dz^2 + 2*H(5)*(Tinf-T(i,j))/(k*dr) + 2*H(6)*(Tinf-T(i,j))/(k*dz) );
    % موازنه انرژی گوشه های داخلی با حجم ۳/۴
    i = z_tb; j = r_Rc; r_val = r(j);
    q_l = ( (r_val - dr/2) / r_val ) * (T(i,j-1) - T(i,j)) / dr^2;
    q_b = (T(i-1,j) - T(i,j)) / dz^2;
    q_t = 0.5 * ( (r_val - dr/4) / r_val ) * (T(i+1,j) - T(i,j)) / dz^2;
    q_r = 0.5 * ( (r_val + dr/2) / r_val ) * (T(i,j+1) - T(i,j)) / dr^2;
    q_ht = 0.5 * ( (r_val + dr/4) / r_val ) * H(2) * (Tinf - T(i,j)) / (k * dz);
    q_hr = 0.5 * H(3) * (Tinf - T(i,j)) / (k * dr);
    T_new(i,j) = T(i,j) + (alpha * dt / 0.75) * (q_l + q_b + q_t + q_r + q_ht + q_hr);
    i = z_Hc; j = r_Rc; r_val = r(j);
    q_l = ( (r_val - dr/2) / r_val ) * (T(i,j-1) - T(i,j)) / dr^2;
    q_t = (T(i+1,j) - T(i,j)) / dz^2;
    q_b = 0.5 * ( (r_val - dr/4) / r_val ) * (T(i-1,j) - T(i,j)) / dz^2;
    q_r = 0.5 * ( (r_val + dr/2) / r_val ) * (T(i,j+1) - T(i,j)) / dr^2;
    q_hb = 0.5 * ( (r_val + dr/4) / r_val ) * H(4) * (Tinf - T(i,j)) / (k * dz);
    q_hr = 0.5 * H(3) * (Tinf - T(i,j)) / (k * dr);
    T_new(i,j) = T(i,j) + (alpha * dt / 0.75) * (q_l + q_t + q_b + q_r + q_hb + q_hr);
    T = T_new;       % ذخیره داده ها 
    T_centers(1, t_step) = T(round(z_tb / 2), 1);
    T_centers(2, t_step) = T(round((z_tb + z_Hc) / 2), 1);
    T_centers(3, t_step) = T(round((Nz + z_Hc) / 2), 1);
    shot_num = find(t_step == req_steps, 1);
    if ~isempty(shot_num)
        T_clean = T;
        T_clean(z_tb + 1 : z_Hc - 1, r_Rc + 1 : Nr) = NaN;    % حذف گره های خارج از قطعه
        T_clean(z_Hc : Nz, r_R3 + 1 : Nr) = NaN;
        T_saved{shot_num} = T_clean;
    end
end
end