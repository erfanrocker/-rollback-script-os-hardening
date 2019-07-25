###############################################################################
# BEGIN fix (333 / 357) for 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_local_packages'
###############################################################################
(>&2 echo "Remediating rule 333/357: 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_local_packages'")

if grep --silent ^localpkg_gpgcheck /etc/yum.conf ; then
        sed -i "s/^localpkg_gpgcheck.*/localpkg_gpgcheck=1/g" /etc/yum.conf
else
        echo -e "\n# Set localpkg_gpgcheck to 1 per security requirements" >> /etc/yum.conf
        echo "localpkg_gpgcheck=1" >> /etc/yum.conf
fi
# END fix for 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_local_packages'
function local_packages {

local tool="$1"
}

if  [[ $1 = "--rollback" ]]; then
	(>&2 echo "Rollback Remediating rule 333/357: 'xccdf_org.ssgproject.content_rule_ensure_gpgcheck_local_packages'")
	sed -i '/Set localpkg_gpgcheck/d' /etc/yum.conf
	sed -i '/localpkg_gpgcheck=1/d' /etc/yum.conf
fi