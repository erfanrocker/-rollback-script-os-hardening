###############################################################################
# BEGIN fix (206 / 357) for 'xccdf_org.ssgproject.content_rule_accounts_tmout'
###############################################################################
(>&2 echo "Remediating rule 206/357: 'xccdf_org.ssgproject.content_rule_accounts_tmout'")

var_accounts_tmout="600"

if grep --silent ^TMOUT /etc/profile ; then
        sed -i "s/^TMOUT.*/TMOUT=$var_accounts_tmout/g" /etc/profile
else
        echo -e "\n# Set TMOUT to $var_accounts_tmout per security requirements" >> /etc/profile
        echo "TMOUT=$var_accounts_tmout" >> /etc/profile
fi
# END fix for 'xccdf_org.ssgproject.content_rule_accounts_tmou

# Rollback Script

function tmout {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Rollback Remediating rule 45/357: 'xccdf_org.ssgproject.content_rule_sshd_use_priv_separation'")
	replace_or_append '/etc/ssh/sshd_config' '^UsePrivilegeSeparation' 'sandbox' 'CCE-80223-1' '%s %s'
else
	replace_or_append '/etc/ssh/sshd_config' '^UsePrivilegeSeparation' 'sandbox' 'CCE-80223-1' '%s %s'
fi