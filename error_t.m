function[N, error_percentile] = error_t(arith_ai, arith_ae)
     x = arith_ai;
     y = arith_ae;
%     
     epsilon= 1e-5; 
     % perecentile error(t) as function of time
    error_percentile = (x-y)./(y+epsilon)*100;
    M= length(error_percentile);
    N=linspace(1,M,M);
end
    