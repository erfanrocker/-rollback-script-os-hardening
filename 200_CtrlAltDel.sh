###############################################################################
# BEGIN fix (200 / 357) for 'xccdf_org.ssgproject.content_rule_disable_ctrlaltdel_reboot'
###############################################################################
(>&2 echo "Remediating rule 200/357: 'xccdf_org.ssgproject.content_rule_disable_ctrlaltdel_reboot'")
# Reference: https://access.redhat.com/solutions/1123873
systemctl mask ctrl-alt-del.target
# END fix for 'xccdf_org.ssgproject.content_rule_disable_ctrlaltdel_reboot'