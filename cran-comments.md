Dear CRAN maintainers,

this is an update with some important bugfixes. All internal tests and R CMD check passed locally and on winbuilder (devel).

Regarding the potential NOTE on the 503 ("forbidden") error when checking a link to the journal Collabra in the README.md: I double-checked that it works in a browser. I assume that Collabra blocks automated access from command line tools like curl.


## R CMD check results

── R CMD check results ─── reproducibleRchunks 1.2.21 ────
Duration: 53.3s

0 errors ✔ | 0 warnings ✔ | 0 notes ✔

R CMD check succeeded

