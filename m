Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941904;
	b=XBZHSXIfbUXsjZaicetCgH/U8YM8/RgTgkxCz9SNh2emzfCjYeNNLv/6kBjvkKNg720Z
	 lF6wwEDxffckdJhRehzxnbDwqyWuNSx7yoWJ8Nw4tqs6NTth4Hz1ikWNeZd3O/4K197Vq
	 xLl2h8bnuNln/RhBInM0a8V1ZH75Exwcq3VRhJEpMk+Zjh+1paurhqw+wIf8z2jCOSGVC
	 f8xrHJe8ToeN9+VBt3WD1XhFT4Eq2R7Ry2e3XosELJqlMlxqWaJn/Az91TRgYOCRFZ8Eq
	 jQNYkaCPxDgGPrxKS46ShBlzSuWDBWIwnK27EpBG4L40r7kOR0b5zRkhof7KMBjzH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941904;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y9SZmDD/Vq9JB4L5FqKou7CG5l0V1Sg4H/cDOnXngJ8=;
	b=GCVOcoT5yTTG4Mt9JtWSQSW8PX+xJhUWryHyVofeOXr92QPIwegL2t4tIYOH1qkeKS4K
	 km+CPxTN7MqQhD5/yMh+YhCOU1pvl2ftTqcaGABJDTUAMJkX+qD0vH0zu2aNJidpFRwV6
	 w78KCp5rpVQRZ5ypROVK6hlQHPlRuCd0BJZgMHstWnE+k39yiojmYWmbIBKAvykqTm+DD
	 ezl1nDx0DxP+C0veTF0DTmoTaTTy6bk3NIJ+ZISUxKaxsxs1gjR9JnxXKXKdE+zHrsrEC
	 PmCiToUPcUfCUK4GiJzhC9oiyXXDxbFzCGdVgOwLp/kJ54HW8dZnf6um4BfYnOsZ5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=aw+cIJKS;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693F9606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=aw+cIJKS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=y9SZ
	mDD/Vq9JB4L5FqKou7CG5l0V1Sg4H/cDOnXngJ8=; b=aw+cIJKSnM01aajWK5Vf
	b2usJEAL6J87zcBatbwRFgkH+7pykDiDshs92yZzJ7LlIF2oQ0dOYIL0OWb/sY/I
	wI9HhVR7ElOqAeak/JNspLyK7t48qhD5tliTsCXm4aL/njWnJ9UZLnZZzoIo8CRN
	W65EAySmp/BXv6L6ymgbsHFJDiknK6+Eg6Y4kF4LKz4QHUJ+44x9PwS6bOVKy5vc
	Z1lJvsumWNFbLR+m6xOzNy1AtFsnpye0nDnzKDkz6TUNbg4YXfc51ZkS8n3gPi8o
	elTu8sR1aybCFzKv6gcIQlNHf/N0/s/ST+EeKalZ/V/D1k348BfpXs4IDhAk5fza
	fg==
Received: (qmail 937947 invoked from network); 10 Dec 2026 23:31:41 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:31:41 +0100
X-UD-Smtp-Session: l3s3148p1@A9OsI09iFtUujnuq
Date: Thu, 10 Dec 2026 23:31:40 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2] i2c: add subsys_i2c_driver() macro
Message-ID: <axsoTGWMI7uXJoLC@shikoro>
References: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sS2FZy5h4YNQiQJ+"
Content-Disposition: inline
In-Reply-To: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>

--sS2FZy5h4YNQiQJ+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 05:43:21PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>=20
> Add subsys_i2c_driver() so that I2C drivers registered at the
> subsys_initcall() level can avoid the open-coded init/exit boilerplate.
> It replaces subsys_initcall() plus module_exit() and is a parallel of
> module_i2c_driver() with the init call promoted to subsys_initcall() when
> built in.
>=20
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Replaced the old version with this one in my for-andi branch, thanks!


--sS2FZy5h4YNQiQJ+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsbKEwACgkQFA3kzBSg
Kbbs2RAAtPfO5Cyx8JiFJNoOLoWpRh5iPDx05uu2ZRRM91gqJuXAnnOzTSAuk3jG
Yip3y5DAwzIbT5KV1RLs1fkNco3L5GJfnVLXHdZhKzvdDmujb8udGkt0yCvXjspI
IbBW7KvJ35RhfY44GB9UoVinBwXDzCJE8pLJufNT6/Tqh3jLaORElWflt3EahKRK
RQ9IGPVse/hQtzXR6QLoJLOSwjIrckIyCqjNAYnCf8sIUN3VhV+0scnpJg6+nGPR
oP5Nhi9Y77OcHpmsigjygbIiLkNuapC0kv/6nnFlokJ5T0jH3/gUleLRPSMHd9rg
gQjWYHdvDJ8sB/Zzb8cpw48uGX+A/nk4w6q+4QD8rDZw3hG7VulZ6Cc7TT3iwe6k
ORqa7/iQPujIWZ28gP2MaIT1RlfyBeNUbH00oalB170QU+whax5izvnxtfYYM59G
UPYAjsUtwgp49Tzv1vLnEUcPnW8CwKD1SEiegjs6LUBV4nwtKM4Eya82wvMY/TSn
wxLRtJi/flMlpvJk8Yw3hIQ5PYx/QkGyoXgacfI9y6BtbmCMjfs/vg5ZScryuhEF
+qX9CHKWyfWnYKl/m6fi9Ld1p2JjncuRjQDSlyJvqsz0E6JaO2koQh1+omsnSGJP
2IrEgKat4eNo4cIM9EcDsaTJU6c1YvmySJDol8eU/Q9Or8NHkwo=
=RjQy
-----END PGP SIGNATURE-----

--sS2FZy5h4YNQiQJ+--
