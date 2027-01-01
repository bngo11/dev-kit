#!/usr/bin/env python3

import re

VERSION_RE = re.compile(r"/linux/x64/([0-9.]+)/")


async def generate(hub, **pkginfo):
	url = await hub.pkgtools.fetch.get_url_from_redirect(
		"https://api.gitkraken.dev/releases/production/linux/x64/active/gitkraken-amd64.tar.gz"
	)
	if not url:
		raise hub.pkgtools.ebuild.BreezyError("Could not resolve GitKraken download redirect URL.")
	match = VERSION_RE.search(url)
	if not match:
		raise hub.pkgtools.ebuild.BreezyError(f"Could not extract version from redirect URL: {url}")
	release = match.group(1)
	final_name = f"gitkraken-amd64-{release}.tar.gz"
	ebuild = hub.pkgtools.ebuild.BreezyBuild(
		**pkginfo,
		version=release,
		artifacts=[hub.pkgtools.ebuild.Artifact(url=url, final_name=final_name)],
	)
	ebuild.push()


# vim: ts=4 sw=4 noet
