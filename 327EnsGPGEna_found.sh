###############################################################################
# BEGIN fix (327 / 357) for 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_never_disabled'
###############################################################################
(>&2 echo "Remediating rule 327/357: 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_never_disabled'")
sed -i 's/gpgcheck=.*/gpgcheck=1/g' /etc/yum.repos.d/*
# END fix for 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_never_disabled'

function net_conf {
# Load function arguments into local variables

local tool="$1"
}

if  [[ $1 = "--rollback" ]]; then
    (>&2 echo "Remediating rule 327/357: 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_never_disabled'")

	sed -i 's/gpgcheck=.*/gpgcheck=0/g' /etc/yum.repos.d/*

fi
