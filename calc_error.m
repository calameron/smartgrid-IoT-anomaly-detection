function[error] = calc_error(actual_vec, converted_vec)

length_act = length(actual_vec);
length_conv = length(converted_vec);

if length_act > length_conv
    actual_vec = actual_vec(1:length_conv);
end

if length_act < length_conv
    converted_vec = converted_vec(1:length_act);
end
 


error = ((converted_vec - actual_vec)./converted_vec)*100;
    
end
    