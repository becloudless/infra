locals {
  zone = "bcl.tf"
}

# the edge nodes of lhl.tf: `edge.lhl.tf` has the address of every node. It is the MX, the apex needs A records (no CNAME), the other names
# are a CNAME to it. A node added to edge.lhl.tf must be added to `edge.values.nodes` of kube/clusters/bcl/bcl/bcl.hr.yaml
data "dns_a_record_set" "edge" {
  host = "edge.lhl.tf"
}

# SSH over TLS (port 422, SNI bcl1.bcl.tf) handled by the nginx of the lar.lhl.tf router
resource "ovh_domain_zone_record" "bcl1_bcl_tf_cname" {
  zone      = local.zone
  subdomain = "bcl1"
  fieldtype = "CNAME"
  ttl       = "60"
  target    = "lar.lhl.tf."
}

# every app of the cluster, through the edge nodes: the apex (the landing page) and every name
resource "ovh_domain_zone_record" "bcl_tf_a" {
  for_each  = toset(data.dns_a_record_set.edge.addrs)
  zone      = local.zone
  subdomain = ""
  fieldtype = "A"
  ttl       = "60"
  target    = each.value
}

resource "ovh_domain_zone_record" "wildcard_bcl_tf_cname" {
  zone      = local.zone
  subdomain = "*"
  fieldtype = "CNAME"
  ttl       = "60"
  target    = "edge.lhl.tf."
}

# the clients of the mails (submission, IMAP): an SRV target, so A records (no CNAME)
resource "ovh_domain_zone_record" "mail_bcl_tf_a" {
  for_each  = toset(data.dns_a_record_set.edge.addrs)
  zone      = local.zone
  subdomain = "mail"
  fieldtype = "A"
  ttl       = "60"
  target    = each.value
}

# the mails of bcl.tf: mailu of the cluster, received by the edge nodes (MX edge.lhl.tf) and sent by their relays. mail.bcl.tf (the clients)
# has the address of every edge (so the SPF `mx a:mail.bcl.tf` covers the relays)
# The DKIM key is the one mailu generated at its first start and keeps in its database (web UI > Mail domains > bcl.tf > DNS, or
# `dns_dkim` of the admin API `/api/v1/domain/bcl.tf`): a new database (mariadb volume deleted) generates a new key, to publish again.
module "mail_bcl_tf" {
  source      = "git@github.com:becloudless/becloudless.git//terraform/modules/ovh-mail?ref=develop"
  dkim_p      = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEArOhnCAB/oOryHKoZCX3ge2E+Fj+Qe414cX5S9sP83cDTHmP3ZfooGgTK/tbWeccfoiK8BZpG0ewlrLrWNQxjSaqyKFVduoWmBoEg5d9RxYpkk5SSe6qssjdutdWU24FmH9vwi4Xc+Tly/Am3pBz//u+e5perrbeTGdZPGyGedgIaSGk2V0HdprmPelP6ftAWCEYezad/syjKiDaBDPyosnN0kYpZWgeHJ+sHJb7z8loaHVYFGj0T6PsMYGvNIUoeagR6OtEzNfI6g1EG+rlVzH1BlrpIzj3BPa53VeP+rTbCU7ASW8Ktt3WgO0cUn/p+SHaY1VZvIm8I9LOc98dFBwIDAQAB"
  mail_domain = "mail.bcl.tf"
  domain      = local.zone
  mx_host     = "edge.lhl.tf"
}
