#!/bin/bash

main_path="/mnt/f/Project_AD"
code_path=${main_path}/Code
orig_path=${main_path}/Data_orig
prep_path=${main_path}/Data_prep
proc_path=${main_path}/Data_proc

main_path2="/mnt/g/Project_AD"
code_path2=${main_path2}/Code
orig_path2=${main_path2}/Data_orig
prep_path2=${main_path2}/Data_prep
proc_path2=${main_path2}/Data_proc

export SUBJECTS_DIR=${main_path2}

mris_preproc --fsgd ${main_path2}/Data_analysis/glm_design.fsgd --target fsaverage --hemi lh --meas thickness --out ${main_path2}/Data_analysis/lh_thickness.mgh
mris_preproc --fsgd ${main_path2}/Data_analysis/glm_design.fsgd --target fsaverage --hemi rh --meas thickness --out ${main_path2}/Data_analysis/rh_thickness.mgh

mri_glmfit --y ${main_path2}/Data_analysis/lh_thickness.mgh --fsgd ${main_path2}/Data_analysis/glm_design.fsgd --C ${main_path2}/Data_analysis/glm_design.mtx \
	--glmdir ${main_path2}/Data_analysis/lh --fwhm 10 --surface fsaverage lh --eres-save
mri_glmfit --y ${main_path2}/Data_analysis/lh_thickness.mgh --fsgd ${main_path2}/Data_analysis/glm_design.fsgd --C ${main_path2}/Data_analysis/glm_design.mtx \
	--glmdir ${main_path2}/Data_analysis/rh --fwhm 10 --surface fsaverage rh --eres-save

mri_glmfit-sim --glmdir ${main_path2}/Data_analysis/lh --2spaces --cwp 0.05 --perm 1000 3 abs
mri_glmfit-sim --glmdir ${main_path2}/Data_analysis/rh --2spaces --cwp 0.05 --perm 1000 3 abs
