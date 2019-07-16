###############################################################################
# BEGIN fix (232 / 357) for 'xccdf_org.ssgproject.content_rule_auditd_audispd_syslog_plugin_activated'
###############################################################################
(>&2 echo "Remediating rule 232/357: 'xccdf_org.ssgproject.content_rule_auditd_audispd_syslog_plugin_activated'")

grep -q ^active /etc/audisp/plugins.d/syslog.conf && \
  sed -i "s/active.*/active = yes/g" /etc/audisp/plugins.d/syslog.conf
if ! [ $? -eq 0 ]; then
    echo "active = yes" >> /etc/audisp/plugins.d/syslog.conf
fi
# END fix for 'xccdf_org.ssgproject.content_rule_auditd_audispd_syslog_plugin_activated'
	#   ========================================================
	# || Rollback ||
	#   ========================================================

if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Rollback Remediating rule 232/357: 'xccdf_org.ssgproject.content_rule_audit_rules_kernel_module_loading_init'")
	  sed -i "s/active.*/active = no/g" /etc/audisp/plugins.d/syslog.conf
fi