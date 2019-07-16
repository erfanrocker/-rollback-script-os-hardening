###############################################################################
# BEGIN fix (298 / 357) for 'xccdf_org.ssgproject.content_rule_audit_rules_immutable'
###############################################################################
(>&2 echo "Remediating rule 298/357: 'xccdf_org.ssgproject.content_rule_audit_rules_immutable'")

# Traverse all of:
#
# /etc/audit/audit.rules,			(for auditctl case)
# /etc/audit/rules.d/*.rules			(for augenrules case)
#
# files to check if '-e .*' setting is present in that '*.rules' file already.
# If found, delete such occurrence since auditctl(8) manual page instructs the
# '-e 2' rule should be placed as the last rule in the configuration
find /etc/audit /etc/audit/rules.d -maxdepth 1 -type f -name *.rules -exec sed -i '/-e[[:space:]]\+.*/d' {} ';'

# Append '-e 2' requirement at the end of both:
# * /etc/audit/audit.rules file 		(for auditctl case)
# * /etc/audit/rules.d/immutable.rules		(for augenrules case)

for AUDIT_FILE in "/etc/audit/audit.rules" "/etc/audit/rules.d/immutable.rules"
do
	echo '' >> $AUDIT_FILE
	echo '# Set the audit.rules configuration immutable per security requirements' >> $AUDIT_FILE
	echo '# Reboot is required to change audit rules once this setting is applied' >> $AUDIT_FILE
	echo '-e 2' >> $AUDIT_FILE
done
# END fix for 'xccdf_org.ssgproject.content_rule_audit_rules_immutable'

# Rollback Script

function log_def {

local tool="$1"
}

for AUDIT_FILE in "/etc/audit/audit.rules" "/etc/audit/rules.d/immutable.rules"
do
if  [[ $1 = "--rollback" ]]; then

	(>&2 echo "Rollback Remediating rule 298/357: 'xccdf_org.ssgproject.content_rule_audit_rules_immutable'")
	sed -i '/-e 2/d' $AUDIT_FILE
	sed -i '/Set\s*the\s.*audit.rules/d' $AUDIT_FILE
	sed -i '/Reboot\s*is\s*required\s*to\s*change\s*audit/d' $AUDIT_FILE
fi
done