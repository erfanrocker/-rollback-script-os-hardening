###############################################################################
# BEGIN fix (204 / 357) for 'xccdf_org.ssgproject.content_rule_banner_etc_issue'
###############################################################################
###############################################################################
#                            Rollback Login Banner
###############################################################################
(>&2 echo "Rollback Remediating rule 204/357: 'xccdf_org.ssgproject.content_rule_banner_etc_issue'")

login_banner_text="/\S
Kernel /\r on an /\m"
# There was a regular-expression matching various banners, needs to be expanded
# When there are multiple banners in login_banner_text, the first banner should be the one for RHEL7
expanded=$(echo "$login_banner_text" | sed 's/(\\\\\x27)\*/\\\x27/g;s/(\\\x27)\*//g;s/\^(\(.*\)|.*$/\1/g;s/\[\\s\\n\][+*]/ /g;s/\\//g;s/[^-]- /\n\n-/g;s/(n)\**//g')
formatted=$(echo "$expanded" | fold -sw 80)

cat <<EOF >/etc/issue
$formatted
EOF

printf "\n" >> /etc/issue
# END fix for 'xccdf_org.ssgproject.content_rule_banner_etc_issue'