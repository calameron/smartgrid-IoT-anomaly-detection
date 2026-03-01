% script arithmetic to vector
% author: Moshe Donko
clear;  

% cd 'D:\energy transferpostreview\processing';
% path_to_file = "D:\energy transferpostreview\processing\X.csv";
% path_to_file = "D:\energy transferpostreview\processing\VER2\X.xlsx";
% path_to_file = "D:\energy transferpostreview\processing\VER2\1.xlsx";
% Arith data

import_export = 'export';
active_reactive = 'active';
reduction_factor = 0.5;
data_main_path = "D:\energy transferpostreview\processing\VER2\data\";
part_num = 'p6_ash';
arith_num = 279;
vec_num = 601;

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

show_plot = 'error';
% show_plot = 'actual_vs_converted';
% show_plot = 'import_vs_export';

hist_title = string("Histogram - "+active_reactive+" "+import_export+" energy convertion error");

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
