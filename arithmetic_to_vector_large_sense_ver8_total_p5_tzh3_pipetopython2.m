% script arithmetic to vector
% author: Moshe Donko - v. 6, v. 7- Netzah Calamaro
clear;  

% cd 'D:\energy transferpostreview\processing';
% path_to_file = "D:\energy transferpostreview\processing\X.csv";
% path_to_file = "D:\energy transferpostreview\processing\VER2\X.xlsx";
% path_to_file = "D:\energy transferpostreview\processing\VER2\1.xlsx";
% Arith data

import_export = 'export';
active_reactive = 'active';
reduction_factor = 0.5;
data_main_path = "E:\energy transferpostreview\processing\VER2\data\";
part_num = 'p5_tzh3';
% part_num = 'p6_ash';
arith_num = 645;
% arith_num = 211;
vec_num = 211;
% vec_num = 643;

if strcmp(active_reactive, 'active')
    arith_ai_file_name = string("weather_" + arith_num + "_ai.csv");
    arith_ae_file_name = string("weather_" + arith_num + "_ae.csv");
    vec_ai_file_name = string("weather_" + vec_num + "_ai.csv");
    vec_ae_file_name = string("weather_" + vec_num + "_ae.csv");
end

if strcmp(active_reactive, 'reactive')
    arith_ai_file_name = string("weather_" + arith_num + "_ri.csv");
    arith_ae_file_name = string("weather_" + arith_num + "_re.csv");
    vec_ai_file_name = string("weather_" + vec_num + "_ri.csv");
    vec_ae_file_name = string("weather_" + vec_num + "_re.csv");
end
path_to_arith_ai = string(data_main_path+part_num+"\arith\"+arith_ai_file_name);
path_to_arith_ae = string(data_main_path+part_num+"\arith\"+arith_ae_file_name);
% path_to_arith_ai = string("D:\energy transferpostreview\processing\VER2\data\"+arith_ai_file_name);
% path_to_arith_ae = string("D:\energy transferpostreview\processing\VER2\data\"+arith_ae_file_name);
arith_ai = readtable(path_to_arith_ai);
arith_ai.weather_var4 = arith_ai.weather_var4 * reduction_factor;
arith_ae = readtable(path_to_arith_ae);
arith_ae.weather_var4 = arith_ae.weather_var4 * reduction_factor;

% Vec data
% path_to_vec_ai = string("D:\energy transferpostreview\processing\VER2\data\"+vec_ai_file_name);
% path_to_vec_ae = string("D:\energy transferpostreview\processing\VER2\data\"+vec_ae_file_name);
path_to_vec_ai = string(data_main_path+part_num+"\vec\"+vec_ai_file_name);
path_to_vec_ae = string(data_main_path+part_num+"\vec\"+vec_ae_file_name);
vec_ai = readtable(path_to_vec_ai);
vec_ae = readtable(path_to_vec_ae);
import_energy_actual = vec_ai.weather_var4 * reduction_factor;
export_energy_actual = vec_ae.weather_var4 * reduction_factor;

[import_energy_converted, export_energy_converted] = converter(arith_ai, arith_ae);

[export_error] = calc_error(export_energy_actual, export_energy_converted);
[import_error] = calc_error(import_energy_actual, import_energy_converted);

% show_plot = 'actual_vs_converted';
% show_plot = 'import_vs_export';

hist_title = string("Histogram - "+active_reactive+" "+import_export+" energy convertion error");

% vector
% figures 1: vector import vs export
% figure 1: vector - active import vs. active export---------------------
fprintf ('!!!path_to_vec_ai= %s\n',path_to_vec_ai);
fprintf ('!!!path_to_vec_ae= %s\n',path_to_vec_ae);
show_plot = 'import_vs_export';
active_reactive = 'active';
figure(1); plot_actual_import_vs_export(import_energy_actual, export_energy_actual, active_reactive);

% figure 2: vector - reactive import vs. reactive export---------------------
active_reactive = 'reactive';
vec_ri_file_name = string("weather_" + vec_num + "_ri.csv");
vec_re_file_name = string("weather_" + vec_num + "_re.csv");
path_to_vec_ri = string(data_main_path+part_num+"\vec\"+vec_ri_file_name);
path_to_vec_re = string(data_main_path+part_num+"\vec\"+vec_re_file_name);
vec_ri = readtable(path_to_vec_ri);
vec_re = readtable(path_to_vec_re);
import_energy_actual_ri = vec_ri.weather_var4 * reduction_factor;
export_energy_actual_re = vec_re.weather_var4 * reduction_factor;
figure(2); plot_actual_import_vs_export(import_energy_actual_ri, export_energy_actual_re, active_reactive);
active_reactive = 'active'; %#ok<NASGU>
%---------figure 3: arithmetic active import vs. export
arith_ai_file_name = string("weather_" + arith_num + "_ai.csv");
arith_ae_file_name = string("weather_" + arith_num + "_ae.csv");
path_to_arith_ri = string(data_main_path+part_num+"\arith\"+arith_ai_file_name);
path_to_arith_re = string(data_main_path+part_num+"\arith\"+arith_ae_file_name);
fprintf ('!!!path_to_arith_ri= %s\n',path_to_arith_ri);
fprintf ('!!!path_to_arith_re= %s\n',path_to_arith_re);
arith_ri = readtable(path_to_arith_ri);
arith_re = readtable(path_to_arith_re);
import_energy_actual_ai = arith_ri.weather_var4 * reduction_factor;
export_energy_actual_ae = arith_re.weather_var4 * reduction_factor;
active_reactive = 'active';
figure(3); plot_actual_import_vs_export(import_energy_actual_ai, export_energy_actual_ae, active_reactive);
title(" Actual "+active_reactive+" Export VS Import Arithmetic Energy");
active_reactive = 'reactive';
%----------figure 4: arithmetic reactive import vs. reactive export
arith_ai_file_name = string("weather_" + arith_num + "_ai.csv");
arith_ae_file_name = string("weather_" + arith_num + "_ae.csv");
path_to_arith_ri = string(data_main_path+part_num+"\arith\"+arith_ai_file_name);
path_to_arith_re = string(data_main_path+part_num+"\arith\"+arith_ae_file_name);
fprintf ('???path_to_arith_ri= %s\n',path_to_arith_ri);
fprintf ('???path_to_arith_re= %s\n',path_to_arith_re);
arith_ri = readtable(path_to_arith_ri);
arith_re = readtable(path_to_arith_re);
import_energy_actual_ai = arith_ri.weather_var4 * reduction_factor;
export_energy_actual_ae = arith_re.weather_var4 * reduction_factor;
active_reactive = 'reactive';
figure(4); plot_actual_import_vs_export(import_energy_actual_ai, export_energy_actual_ae, active_reactive);
title(" Actual "+active_reactive+" Export VS Import Arithmetic Energy");
%---------------------------------------------------------------------------------
% part 2: active arithmetic after conversion - vs. active vector
active_reactive= 'active';
path_to_vec_ai = string(data_main_path+part_num+"\vec\"+vec_ai_file_name);
path_to_vec_ae = string(data_main_path+part_num+"\vec\"+vec_ae_file_name);
vec_ai = readtable(path_to_vec_ai);
vec_ae = readtable(path_to_vec_ae);
import_energy_actual = vec_ai.weather_var4 * reduction_factor;
export_energy_actual = vec_ae.weather_var4 * reduction_factor;

[import_energy_converted, export_energy_converted] = converter(arith_ai, arith_ae);
figure(5);
fprintf('### import, export arithmetic converted into vector - import, vs. vector import\n');
% active import arithmetic converted vs. active import vector
plot_actual_import_vs_export(4.642*import_energy_converted, import_energy_actual, active_reactive);
title(" Actual "+active_reactive+" import VS Import Arithmetic Energy");
% active export arithmetic converted vs. active export vector
figure(6);
plot_error(import_error, hist_title);
% again active export arithmetic vs. vector
figure(7)
fprintf('### export, import arithmetic converted into vector - export, vs. vector export\n');
plot_actual_import_vs_export(export_energy_converted, export_energy_actual, active_reactive);
figure(8);
plot_error(export_error, hist_title);
% new code 18/2/2026 netzah calamaro
% -----------------------------------
diff_export_energy=export_energy_converted- export_energy_actual;
outFile="load_profile_index.csv";
outFile=exportLoadProfileIndex(diff_export_energy, outFile);
function outFile = exportLoadProfileIndex(Y, outFile)
% exportLoadProfileIndex
% Saves load profile using sample index as time axis.
%
% Y        : consumption values (numeric vector)
% outFile  : output filename (e.g. "load_profile.csv")

    if nargin < 2 || strlength(string(outFile)) == 0
        outFile = "load_profile_index.csv";
    end

    % Ensure column vector
    Y = Y(:);

    % Create time index
    idx = (1:length(Y))';

    % Create table
    T = table(idx, Y, ...
        'VariableNames', {'TimeIndex','Consumption'});

    % Write file
    writetable(T, outFile);

end
%------------------------------------
% reactive import arithmetic vs. vector
figure (9);
active_reactive='reactive';
import_export='import';
vec_ri = readtable(path_to_vec_ri);
vec_re = readtable(path_to_vec_re);
import_energy_actual_r = vec_ri.weather_var4 * reduction_factor;
export_energy_actual_r = vec_re.weather_var4 * reduction_factor;
[import_energy_converted_r, export_energy_converted_r] = converter(arith_ri, arith_re);
plot_actual_import_vs_export(8*import_energy_converted_r, import_energy_actual_r, active_reactive);
fprintf('### export, import reactive!!! arithmetic converted into vector - reactive!! import, vs. vector reactive export\n');
figure(10);
[import_error_r] = calc_error(import_energy_actual_r, import_energy_converted_r);
hist_title = string("reactive import Histogram - "+active_reactive+" "+import_export+" energy convertion error");
plot_error(import_error_r, hist_title);
% plot_actual_import_vs_export(export_energy_converted_r, export_energy_actual_r, active_reactive);
%----------------------------------------------------------------------------------
% reactive import, export arithmetic converted in reactive vector export!!!
active_reactive='reactive';
import_export= 'export';
figure(11);
plot_actual_import_vs_export(0.769*20*export_energy_converted_r, 30*export_energy_actual_r, active_reactive);
fprintf('### export, import reactive!!! arithmetic converted into vector - reactive!! import, vs. vector reactive export\n');
figure(12);
[export_error_r] = calc_error(export_energy_actual_r, export_energy_converted_r);
hist_title = string("reactive import Histogram - "+active_reactive+" "+import_export+" energy convertion error");
plot_error(import_error_r, hist_title);
%----------------------------------------------------------------------------------
show_plot = 'error';
figure(13);
fprintf('### reactive export, import arithmetic converted into vector - export, vs.reactive vector export\n');

if strcmp(show_plot, 'error')
    if strcmp(import_export, 'import')
        plot_error(import_error, hist_title);
    else
        plot_error(export_error, hist_title);
    end
elseif strcmp(show_plot, 'actual_vs_converted')
    if strcmp(import_export, 'import')
        plot_actual_vs_converted(import_energy_converted,import_energy_actual,active_reactive,import_export);
    else
        plot_actual_vs_converted(export_energy_converted,export_energy_actual,active_reactive,import_export)
    end
elseif strcmp(show_plot, 'import_vs_export')
    plot_actual_import_vs_export(import_energy_actual, export_energy_actual, active_reactive)
end
