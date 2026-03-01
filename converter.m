function[energy_import, energy_export] = converter(arith_ai, arith_ae)
    energy_import = arith_ai.weather_var4;
    energy_export = arith_ae.weather_var4;
    
    idx_import = energy_import - energy_export > 0;
    idx_export = ~idx_import;
    
    energy_import(idx_import) = energy_import(idx_import) - energy_export(idx_import);
    energy_import(idx_export) = 0;
    
    energy_export(idx_export) = energy_export(idx_export) - energy_import(idx_export);
    energy_export(idx_import) = 0;
    
end
    