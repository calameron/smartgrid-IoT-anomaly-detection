function plot_actual_import_vs_export(import_energy_actual,export_energy_actual,active_reactive)

name_1 = "Actual Vec "+active_reactive+" Import Energy";
name_2 = "Actual Vec "+active_reactive+" Export Energy";

plot(import_energy_actual, 'b.-','DisplayName', name_1);
hold on;
plot(export_energy_actual, 'r.-', 'DisplayName',name_2);
hold off;

title(" Actual "+active_reactive+" Export VS Import Vec Energy");
ylabel("Vec  Energy");
legend("Location", "best");

end

