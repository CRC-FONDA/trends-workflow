process PHENOLOGY_SOS_EOS {

    container "pangeo/pangeo-notebook"
    // TODO: consider a smaller image

    input:
    tuple val(id), val(endmember)

    output:
    val(id), emit: ids

    script:

    // TODO: remove hard-coded path
    def trendBasePath = "/data/level3"

    """
    python 01_Phenology_sos_eos.py ${trendBasePath}/${endmember} ${id}
    """

}
