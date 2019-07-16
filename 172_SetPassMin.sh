###############################################################################
# BEGIN fix (172 / 357) for 'xccdf_org.ssgproject.content_rule_accounts_minimum_age_login_defs'
###############################################################################
(>&2 echo "Remediating rule 172/357: 'xccdf_org.ssgproject.content_rule_accounts_minimum_age_login_defs'")

var_accounts_minimum_age_login_defs="7"

grep -q ^PASS_MIN_DAYS /etc/login.defs && \
  sed -i "s/PASS_MIN_DAYS.*/PASS_MIN_DAYS     $var_accounts_minimum_age_login_defs/g" /etc/login.defs
if ! [ $? -eq 0 ]; then
    echo "PASS_MIN_DAYS      $var_accounts_minimum_age_login_defs" >> /etc/login.defs
fi
# END fix for 'xccdf_org.ssgproject.content_rule_accounts_minimum_age_login_defs'

# Rollback Script

var_accounts_minimum_age_login_defs_ori="0"

function log_def {

local tool="$1"
}


if  [[ $1 = "--rollback" ]]; then

	(>&2 echo "Remediating rule 172/357: 'xccdf_org.ssgproject.content_rule_accounts_minimum_age_login_defs'")
	sed -i "s/PASS_MIN_DAYS.*/PASS_MIN_DAYS     $var_accounts_minimum_age_login_defs_ori/g" /etc/login.defs
	
fi