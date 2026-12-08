# Sensitivity of long-term trends in European grasslands to endmembers definition.

The aim of the FONDA_trends-nf workflow was to automatize repetitive post-processing steps marked in the workflow diagram below. The overarching goal of the study was to compare long-term trends calculated for a selection of test sites using a wide selection of input parameters.  
The input data of this workflow were 1984-2022 time series of BOA Landsat and Sentinel-2 scenes acquired over 13 sides located across Europe. The Level 1 data used to derive the BOA time series were downloaded from USGS and ESA-Copernicus data repositories and subsequently processed to Level 2 BOA with FORCE. Finally, the data were cross-normalized between sensors to assure consistency of time series. The aforementioned preprocessing, presented in the left portion of the workflow graph, was performed beforehand and was not a part of the FONDA_trends-nf workflow.

### History and contributors

The original workflow was conceptualized and first implemented by [Katarzyna Ewa Lewińska](https://github.com/kelewinska) for the publication:

Lewińska K.E., Okujeni A., Kowalski K., Lehnamm F., Radeloff V.C., Leser U., Hostert P. (2025). Impact of data density and endmember definitions on long-term trends in ground cover fractions across European grasslands Remote Sensing of Environment https://doi.org/10.1016/j.rse.2025.114736

The workflow was them further updated by [Katarzyna Ewa Lewińska](https://github.com/kelewinska): https://github.com/kelewinska/FONDA_trends-nf/tree/revisited

[Friedrich Tschirpke](https://github.com/ftschirpke) added the Nextflow code and [Felix Kummer](https://github.com/Felix-Kummer) further refined the workflow.

### Changes to the original version of the workflow 

With the updates of FORCE and also advancement in the general remote-sensing knowledge, some data processing steps and approaches featured in the [original version of this workflow](https://github.com/kelewinska/FONDA_trends-nf/tree/main) are outdated, or inaccurate. Therefore, this repository offers some improvements, though the workflow is not complete.

The of codes and parameters in this repository have been updated to work with FORCE 3.10.04 and consequently uses the respective structure of the prm files, product names, and functionality available in this FORCE distribution. The codes and parameters are not backward-compatible. 

The main changes, as compared with the [original version of this workflow](https://github.com/kelewinska/FONDA_trends-nf/tree/main), include, but are not limited to:
- updated approach to RBF interpolation 
- Phenology based on PCT (the LSP approach has been deprecated in FORCE)
- Cross-sensor normalization (work in progress)

### Workflow steps

The revisited FONDA_trends-nf workflow comprises the following steps:
- Normalizing the input data across sensors (work in progress)
- Running `force-higher-level` FORCE module with TSA prm files (four, one run for each endmember) to perform Spectral Mixture Analyses (SMA), Land Surface Phenology and Radial Basis Function filtering performed simultaneously   
- derivation of Start of Season and End of Season Dates based on the POL sub-module executed on gv (py script)
- creation of gap-free monthly composites (py script)
- derivation of Cumulative Endmember Fractions (py script)
- AR trend analyses (R script)
- Hypothesis testing using Generalized Lease Square regression (R script)

![](./workflow_v2.jpg)


The status of this workflow is experimental and as stated requires further refinement to adhere to the highest standards of the current state-of-the-art. 


### Related publications:
* Frantz, D., 2019. *FORCE—Landsat + Sentinel-2 Analysis Ready Data and Beyond*. Remote Sensing 11, 1124. https://doi.org/10.3390/rs11091124
* Lewińska, K.E., Hostert, P., Buchner, J., Bleyhl, B., Radeloff, V.C., 2020. *Short-term vegetation loss versus decadal degradation of grasslands in the Caucasus based on Cumulative Endmember Fractions*. Remote Sens. Environ. 248. https://doi.org/10.1016/j.rse.2020.111969
* Ives, A.R., Zhu, L., Wang, F., Zhu, J., Morrow, C.J., Radeloff, V.C., 2021. *Statistical inference for trends in spatiotemporal data*. Remote Sensing of Environment 266, 112678. https://doi.org/10.1016/j.rse.2021.112678
* **Lewińska K.E., Okujeni A., Kowalski K., Lehnamm F., Radeloff V.C., Leser U., Hostert P. (2025). Impact of data density and endmember definitions on long-term trends in ground cover fractions across European grasslands Remote Sensing of Environment https://doi.org/10.1016/j.rse.2025.114736**
