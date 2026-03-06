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

temp_path="${main_path2}/Data_template/Labels"
fsaverage_path="${main_path2}/Data_template/fsaverage"



while IFS=',' read -r PTID TIME_S
do
	TIME_S="${TIME_S//[$'\r\n']/}"
	export SUBJECTS_DIR=${main_path2}

	save_seq=${SUBJECTS_DIR}/Data_prep/${PTID}/T1WI/${TIME_S}/surf2surf
	mkdir ${save_seq}
	annot_seq=${save_seq}/lh.Schaefer2018_200Parcels_7Networks_order.annot
	mri_surf2surf --hemi lh --srcsubject Data_template/fsaverage --sval-annot ${temp_path}/lh.Schaefer2018_200Parcels_7Networks_order.annot \
		--trgsubject Data_prep/${PTID}/T1WI/${TIME_S} --trgsurfval ${annot_seq}
	mris_anatomical_stats -a ${annot_seq} \
		-f ${save_seq}/Schaefer2018_200Parcels_7Networks_order_lh.stats -b Data_prep/${PTID}/T1WI/${TIME_S} lh

	annot_seq=${save_seq}/rh.Schaefer2018_200Parcels_7Networks_order.annot
	mri_surf2surf --hemi rh --srcsubject Data_template/fsaverage --sval-annot ${temp_path}/rh.Schaefer2018_200Parcels_7Networks_order.annot \
		--trgsubject Data_prep/${PTID}/T1WI/${TIME_S} --trgsurfval ${annot_seq}
	mris_anatomical_stats -a ${annot_seq} \
		-f ${save_seq}/Schaefer2018_200Parcels_7Networks_order_rh.stats -b Data_prep/${PTID}/T1WI/${TIME_S} rh

done < ${code_path}/T1WI/Subject_T1WI_surfad.txt


