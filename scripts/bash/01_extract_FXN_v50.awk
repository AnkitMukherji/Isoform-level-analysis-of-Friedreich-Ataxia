BEGIN {
    FS = OFS = "\t"

    print "chromosome","gene_id","gene_name","transcript_id",\
    "transcript_name","transcript_type","start","end","strand",\
    "exon_number","exon_id" > "FXN_exons.tsv"
}

function getval(attr, key, n,a,i,b) {
    n = split(attr,a,";")
    for(i=1;i<=n;i++) {
        if(a[i] ~ "^[[:space:]]*" key "[[:space:]]") {
            split(a[i],b,"\"")
            return b[2]
        }
    }
    return ""
}

$3 == "transcript" && getval($9,"gene_name") == "FXN" {
    tid = getval($9,"transcript_id")

    gene[tid] = getval($9,"gene_id")
    tname[tid] = getval($9,"transcript_name")
    ttype[tid] = getval($9,"transcript_type")
    chr[tid] = $1
    tstart[tid] = $4
    tend[tid] = $5
    strand[tid] = $7
}

$3 == "exon" && getval($9,"gene_name") == "FXN" {
    tid = getval($9,"transcript_id")

    exon_count[tid]++

    print $1,getval($9,"gene_id"),"FXN",tid,\
    getval($9,"transcript_name"),\
    getval($9,"transcript_type"),$4,$5,$7,\
    getval($9,"exon_number"),\
    getval($9,"exon_id") >> "FXN_exons.tsv"
}

END {
    print "gene_id","gene_name","transcript_id",\
    "transcript_name","transcript_type","chromosome",\
    "start","end","strand","exon_count" > "FXN_transcripts.tsv"

    for(tid in gene) {
        print gene[tid],"FXN",tid,tname[tid],ttype[tid],\
        chr[tid],tstart[tid],tend[tid],strand[tid],\
        exon_count[tid] >> "FXN_transcripts.tsv"
    }
}
