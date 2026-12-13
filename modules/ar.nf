process AR {

    container "friedricht/nf-trends:v5"

    input:
    val(id)

    output:
    val(id),          emit: ids
    path("ar-out/*"), emit: paths

    script:

    // TODO: remove hard-coded path
    def trendBasePath = "/data/level3"
    def outPath = "ar-out/"

    """
    mkdir ${outPath}
    Rscript 01_AR.R ${trendBasePath}/cef/${id} ${id} ${outPath}
    """

}
