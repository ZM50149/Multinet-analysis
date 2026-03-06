clc; clear;
main_path = 'G:\Project_AD';
prep_path = fullfile(main_path, 'Data_prep');
proc_path = fullfile(main_path, 'Data_proc');

dr_dir = readtable('F:/Project_AD/Code/T1WI/Subject_T1WI_surf_uni.txt','TextType','string');
dr_dir.Properties.VariableNames = {'Subject', 'Time'};
dr_dir.Time = string(dr_dir.Time);

df = table();
for i = 1:height(dr_dir)

    subj = dr_dir.Subject{i};
    time_s = dr_dir.Time{i};
    file_path = fullfile(proc_path, subj, time_s);
    disp(file_path);   

    Matrix_rsfMRI_rtmp = table2array(readtable(fullfile(file_path, 'Matrix_DTI_meanFA.xlsx')));
    Matrix_rsfMRI_rtmp = mapminmax(Matrix_rsfMRI_rtmp, 0, 1);
    threshold_value = 0.01;
    Matrix_rsfMRI_rtmp_bin = Matrix_rsfMRI_rtmp;
    Matrix_rsfMRI_rtmp_bin(Matrix_rsfMRI_rtmp_bin >= threshold_value) = 1;
    Matrix_rsfMRI_rtmp_bin(Matrix_rsfMRI_rtmp_bin < threshold_value) = 0;
    Matrix_rsfMRI_rtmp(isnan(Matrix_rsfMRI_rtmp)) = 0;

    subject_data = struct();
    % binary
    subject_data.p_assort_bin = assortativity_bin(Matrix_rsfMRI_rtmp_bin,0);
    % p_edgebw_bin = edge_betweenness_bin(Matrix_rsfMRI_rtmp_bin);
    subject_data.p_cluscoef_bin = mean(clustering_coef_wu(Matrix_rsfMRI_rtmp_bin));
    subject_data.p_effici_bin = efficiency_bin(Matrix_rsfMRI_rtmp_bin);
    subject_data.p_distan_bin = mean(mean(distance_bin(Matrix_rsfMRI_rtmp_bin)));

    [p_lambda_bin,p_efficiency_bin,p_ecc_bin,p_radius_bin,p_diameter_bin] = charpath(Matrix_rsfMRI_rtmp);
    subject_data.p_lambda_bin = p_lambda_bin;
    subject_data.p_efficiency_bin = p_efficiency_bin;
    subject_data.p_ecc_bin = mean(p_ecc_bin);
    subject_data.p_radius_bin = p_radius_bin;
    subject_data.p_diameter_bin = p_diameter_bin;
    subject_data.p_degrees_bin = mean(degrees_und(Matrix_rsfMRI_rtmp_bin));
    subject_data.p_kcore_bin = mean(kcoreness_centrality_bu(Matrix_rsfMRI_rtmp_bin));
    % subject_data.p_diffeffi_bin = diffusion_efficiency(Matrix_rsfMRI_rtmp_bin);
    subject_data.p_egicentra_bin = mean(eigenvector_centrality_und(Matrix_rsfMRI_rtmp_bin));
    subject_data.p_flowcoef_bin = mean(flow_coef_bd(Matrix_rsfMRI_rtmp_bin));

    % weight
    subject_data.p_assort_wei = assortativity_wei(Matrix_rsfMRI_rtmp,1);
    % p_edgebw_wei = edge_betweenness_wei(Matrix_rsfMRI_rtmp);
    subject_data.p_cluscoef_wei = mean(clustering_coef_wu(Matrix_rsfMRI_rtmp));
    subject_data.p_effici_wei = efficiency_wei(Matrix_rsfMRI_rtmp);
    subject_data.p_distan_wei = mean(mean(distance_wei(Matrix_rsfMRI_rtmp)));

    [p_lambda_wei,p_efficiency_wei,p_ecc_wei,p_radius_wei,p_diameter_wei] = charpath(Matrix_rsfMRI_rtmp);
    subject_data.p_lambda_wei = p_lambda_wei;
    subject_data.p_efficiency_wei = p_efficiency_wei;
    subject_data.p_ecc_wei = mean(p_ecc_wei);
    subject_data.p_radius_wei = p_radius_wei;
    subject_data.p_diameter_wei = p_diameter_wei;
    subject_data.p_degrees_wei = mean(degrees_und(Matrix_rsfMRI_rtmp));
    subject_data.p_kcore_wei = mean(kcoreness_centrality_bu(Matrix_rsfMRI_rtmp));
    % subject_data.p_diffeffi_wei = diffusion_efficiency(Matrix_rsfMRI_rtmp);
    subject_data.p_egicentra_wei = mean(eigenvector_centrality_und(Matrix_rsfMRI_rtmp));


    graph_data = struct2table(subject_data, AsArray=true);
    
    if isempty(df)
        df = graph_data;
    else
        df = [df; graph_data];
    end

end


writetable(df, fullfile(main_path,'Data_analysis','Graph_DTI_meanFA.xlsx'));


