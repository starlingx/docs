#!/bin/bash
#
# Post-build checks on HTML go here.

if [ -z ${1+x} ]; then echo "Usage: ./htmlChecks.sh <htmlPath> [-W]" && exit 0; fi

. $(pwd)/_utils.sh
if [[ -z ${utils_loaded+x} ]]; then echo "Could not load utilities"; exit 0; fi

htmlPath=$1
error=0

call_dir=$PWD

cd ${htmlPath} || { echo "Can't change to ${htmlPath}"; exit 0; }

message "Checking for \"grey bar\" formatting errors in output ..."
greybar_files=( $(grep -rl --include="*.html" "blockquote" .) )
if [ ${#greybar_files[@]} != 0 ]; then
    warn "Found ${#greybar_files[@]} HTML file(s) with greybar formatting issues:"
    for file in "${greybar_files[@]}"; do
        warn "$file"
    done
    warn "Using a browser, locate vertical grey bars in the left margin of the \
          above file(s), then correct the issue(s) in the corresponding rST file(s)."
    error=1
fi

message "Checking for \".. include::\" errors in output ..."
include_files=( $(grep -rl --include="*.html" -e "start-after" -e "end-before" .) )
if [ ${#include_files[@]} != 0 ]; then
    warn "Found ${#include_files[@]} HTML file(s) with exposed \"start-after\" \
          and \"end-before\" _include argument(s):"
    for file in "${include_files[@]}"; do
        warn "$file"
    done
    warn "Correct the issue(s) in the corresponding rST file(s)."
    error=1
fi

message "Checking for unexpanded substitution errors in output ..."
subst_files=( $(grep -rlo --include="*.html" '[>\s]|\S\+|[<\s]' .) )
if [ ${#subst_files[@]} != 0 ]; then
    warn "Found ${#subst_files[@]} HTML file(s) that may have unexpanded substitution(s):\n"
    grep -ro --include="*.html" '[>\s]|\S\+|[<\s]' . | awk -F: '{if(f!=$1)print ""; f=$1; print $0;}'
    warn "\nCorrect the issue(s) in the corresponding rST file(s).\nHINT: Substitions \
    are not allowed in code blocks, :ref:s,\n:doc:s, or within rST markup such as **, \`\`, and so on."
    error=1
fi


message "Checking for broken internal links ..."
broken_links=( \
               $(grep -rlo --include="*.html" 'href="[^"]*\.html[^"]*"' . \
               | xargs -I {} sh -c 'echo "{}" \
               | grep -o "href=\"[^\"]*\"" \
               | sed "s/href=\"//;s/\"//" \
               | while read link; do [[ ! -f "$(dirname "{}")/$link" ]] && echo "{}:$link"; done') \
            )
[[ ${#broken_links[@]} -gt 0 ]] && { warn "Found broken internal links"; printf '%s\n' "${broken_links[@]}"; error=1; }

message "Checking for images without alt text ..."
missing_alt_report="${call_dir}/tmp/missing_alt_text.txt"
missing_alt=( \
              $(grep -rlo --include="*.html" '<img[^>]*src="[^"]*"[^>]*>' . \
              | grep -v 'alt=') \
            )
[[ ${#missing_alt[@]} -gt 0 ]] && \
   { \
     warn "Found ${#missing_alt[@]} images without alt text. See $missing_alt_report"; \
     printf '%s\n' "${missing_alt[@]}" > ${missing_alt_report}; error=1; \
   }

message "Checking for oversized HTML files ..."
large_files=( $(find . -name "*.html" -size +500k) )
[[ ${#large_files[@]} -gt 0 ]] && { \
                                    warn "Found ${#large_files[@]} large HTML files (>500KB)"; \
                                    printf '%s\n' "${large_files[@]}"; \
                                  }

message "Checking for duplicate HTML file names ..."
duplicate_files=( \
                 $(find . -name "*.html" -printf "%f %p\n" \
                 | sort \
                 | awk '{count[$1]++; files[$1]=files[$1] $2 "\n"} END {for(f in count) if(count[f]>1) printf "%s", files[f]}') \
                )
[[ ${#duplicate_files[@]} -gt 0 ]] && { \
                                        warn "Found ${#duplicate_files[@]} duplicate HTML file names"; \
                                        printf '%s\n' "${duplicate_files[@]}"; error=1; \
                                      }


message "Checking for problematic references ..."
bad_refs=( $(grep -rlo --include="*.html" 'class="problematic"' .) )
if [[ ${#bad_refs[@]} -gt 0 ]]; then
    warn "Found ${#bad_refs[@]} files with problematic references"
    for file in "${bad_refs[@]}"; do
        warn "$(realpath "${call_dir}/${htmlPath}/$file")"
        grep -n 'class="problematic"' "$file" | head -3 | while read line; do
            warn "  $line"
        done
    done
    error=1
fi


# Exit with error code if issues found and -W flag set
if [[ ${error} -eq 1 ]]; then
    if [[ $2 == "-W" ]]; then
        exit 1
    fi
fi
confirmation "... OK"
exit 0
