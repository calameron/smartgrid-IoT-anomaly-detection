function  plot_error(error, hist_title)
histogram(error);
xlabel('Error[%]');
ylabel('Counts');
title(hist_title);
% title('Histogram - Active Export energy convertion error');
end

