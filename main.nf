include { FORCE_HIGHER_LEVEL } from './modules/force-higher_level.nf'
include { PHENOLOGY_SOS_EOS } from './modules/phenology_sos_eos.nf'
include { FOLD_AND_FILL } from './modules/fold_and_fill.nf'
include { CEF } from './modules/cef.nf'
include { AR } from './modules/ar.nf'
include { GLS } from './modules/gls.nf'

workflow {
    def ch_cubefile       = channel.value(params.cube_file)

    def ch_start_date     = channel.value(params.start_date)
    def ch_end_date       = channel.value(params.end_date)

    def ch_endmember_file = channel.value(params.endmember_file)
    def ch_endmembers     = channel.of("gv", "npv", "soil", "shade")

    def ch_input          = channel.of(file(params.input))
        .map{ dirs -> files("${dirs.toUriString()}/*", type: 'dir', checkIfExists: true) }
        .flatten()
        .map{ dir ->
        log.debug "Found ${dir}"
        dir 
        }
        .map{ scene_dir -> tuple( scene_dir.simpleName, scene_dir) } // [tile_id, tile_dir]


    // TODO next mask ([] is placeholder)
    FORCE_HIGHER_LEVEL (ch_input, ch_cubefile, ch_endmembers, ch_endmember_file, [], ch_start_date, ch_end_date)

    // TODO is this filter necessary here?
    PHENOLOGY_SOS_EOS (FORCE_HIGHER_LEVEL.out.phenology_files.filter { id, endmem, phenology_files -> endmem == "gv" } )
    /*FOLD_AND_FILL (PHENOLOGY_SOS_EOS.out.ids)
    CEF (FOLD_AND_FILL.out.ids)
    AR (CEF.out.ids)
    def ARids = AR.out.ids.collect()
    def ARpaths = AR.out.paths.collect()
    GLS (ARids, ARpaths)
    GLS.out.ids.view()*/
}

