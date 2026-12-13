process PHENOLOGY_SOS_EOS {

    container "pangeo/pangeo-notebook"
    // TODO: consider a smaller image

    input:
    tuple val(id), val(endmember), path(phenology_files)

    output:
    val(id), emit: ids

    script:
    """
    01_Phenology_sos_eos.py . ${id}
    """

}
