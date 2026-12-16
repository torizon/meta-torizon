# cpufreq-bench_plot.sh is a bash script (GPL-3.0-or-later) that plots the
# results of cpufreq-bench, which is not installed; the cpupower tool is
# a binary and does not need bash
RDEPENDS:${PN}:remove = "bash"

do_install:append() {
    rm -f ${D}${bindir}/cpufreq-bench_plot.sh
}
