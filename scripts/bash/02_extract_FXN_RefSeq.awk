BEGIN {
    FS = OFS = "\t"

    print "gene_id","gene_name","transcript_id","transcript_name",\
    "transcript_type","chromosome","start","end","strand","exon_count" \
    > "FXN_RefSeq_transcripts.tsv"

    print "chromosome","gene_id","gene_name","transcript_id",\
    "transcript_name","transcript_type","start","end","strand",\
    "exon_number" > "FXN_RefSeq_exons.tsv"
}

function getval(attr,key,n,a) {
    n = split(attr,a,key " \"")
    if(n < 2) return ""
    split(a[2],b,"\"")
    return b[1]
}

$3 == "transcript" && getval($9,"gene_id") == "FXN" {

    tid = getval($9,"transcript_id")

    gene[tid] = "FXN"
    tname[tid] = getval($9,"product")
    ttype[tid] = getval($9,"transcript_biotype")
    chr[tid] = $1
    tstart[tid] = $4
    tend[tid] = $5
    strand[tid] = $7
}

$3 == "exon" && getval($9,"gene_id") == "FXN" {

    tid = getval($9,"transcript_id")

    exon_count[tid]++

    print $1,"FXN","FXN",tid,\
    getval($9,"product"),\
    getval($9,"transcript_biotype"),\
    $4,$5,$7,\
    getval($9,"exon_number") \
    >> "FXN_RefSeq_exons.tsv"
}

END {
    for(tid in gene) {
        print "FXN","FXN",tid,tname[tid],ttype[tid],\
        chr[tid],tstart[tid],tend[tid],strand[tid],\
        exon_count[tid] >> "FXN_RefSeq_transcripts.tsv"
    }
}

