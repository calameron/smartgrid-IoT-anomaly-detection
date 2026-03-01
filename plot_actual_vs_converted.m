function plot_actual_vs_converted(converted_energy, actual_energy, active_reactive, import_export)

name_1 = string("Converted Vec "+active_reactive+" "+import_export+" Energy");
name_2 = string("Actual Vec "+active_reactive+" "+import_export+" Energy");

plot(converted_energy, 'b.-','DisplayName', name_1);
hold on;
plot(actual_energy, 'r.-', 'DisplayName', name_2);
hold off;

title(string("Converted and Actual "+active_reactive+" "+import_export+ "  Vec Energy"));
ylabel("Vec "+active_reactive+" "+import_export+ " Energy");
legend("Location", "best");
end

