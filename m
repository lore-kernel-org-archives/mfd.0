Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851523;
	b=n79wXzu1oI0RsZKOIcMIkD2Del7w41+iSiAA8bhyS++p4/W2/3KurDE5S7eGViPeC3fr
	 uIj/zpm4v+PFN43pl+7YXp2eaUnPF8xBkxnOFwxoJXMXMeK3AHvkeGQ6pq12koPAHuXuU
	 zkVEcCxj4Au/lxOKQmNj28Okqg14uUXK154Dq+4veZ3XTFN69CrRLt3b4GWo3L1MHuprw
	 3T4w4ieffnMEz7HsXTIfPhz20akeYA1OolEyIxcmobuQLFyYcKfO49E6ots3Mln8XWV7y
	 9O6d0NdCbdZoAI/rQGxBYrNhEHxw0lKwZrXyd/NWzFWMNFS+YtbI782W+UyEaUHmbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
	b=Euxl/txgL90bMpEmh/CreV0m+1TXNWMamScsiaB+Mqwmo2Y54we72RW4mZdY/+t0m1bO
	 rKdKbwnLN3JLehblyq4dELvxD0LJnnmwEiExT4UNLJYdhtuyv3AWmK9qIotcFKwWnPczj
	 lqjdouXhw/UvNp2YI8Jlxuzknrep+Emp1IcOKfk5u+KrK0BeBkXI9DOz0jw9JAlScR+Xm
	 uJCfn9p4JEy8Z9bQl2LZ60jIqqhvCdUlKVFovBjW+WgA/TyJN7b/MW0xeA62wZwf3MgkM
	 G+CiRkkwxcQSD7LmMNAKNfBJqXuqLd6vi5KD0GqydrmZKG4TSLjnQ8vEtB+UvfTQbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfMKV78l;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01C7606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 21:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hfMKV78l
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso11754305e9.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 13:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796851521; x=1797456321; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=hfMKV78lUrFa8+0MTeNIF/xFJc9oESPgrpIWT3pbf6Mm1ovIvOsVH1nm9e+kMDqwrv
         9r4v/AXBSIU/X5r/rmsFAR8oxfn+uahOWlQx01y/pL8UN3RzNfGWFpbZdXpDBQbTLiTp
         mLPWsZrY7ra4t7pCGFnFc3BKKIkzADr05Z+3Wb5FeDpzmtQX8wTNh0AizZmtV2XJJ1kq
         3wJGg4thcMCG21fFz6kqYpx/v5QGfmWT62XZg1J09zntFV9P4OW8A8NzagRH58iSk1zz
         Scgi4YzhxI+mrYCsfDlRI4oDqlgV1fs6KbRwEy/Wf/SJZLc4V9RmL0siyu45SjWrz85P
         uitA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851521; x=1797456321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUZFk/3ZRHGc3Vr2hstiTpG+yv3RbJTditWo8DxJbJ0=;
        b=L9wzjzt6COh/IqOWWj+dUBkX+TU7csHb5/8H1SmjK3gxY1XQW+D0yAwvgLpXqYoXg3
         42xhEU8vzmnYWiJhWx3D7e4KPO6nN2OwqQJqSDULhBWAuIH+TKKq1ziroCw16SkM/ALH
         Qhll0/4h3xoginQ0wbEr6Jj0nHmGY1ZIzbW6MTfkzbkp7Mr2dQr5a0KJdLBuh8tSO95E
         dip7GZkchwyeWl5LlwTmr5k4oBLEIhBuAhmX1ia6Zd6g62bAV4MSZvpMplUn9wMLMf3k
         Oyx3NMpZs8cBv+lLv+gYKoLtGuyqZsP54SnHh63rMN52T2a5ULhLVU8o1Oh3Ac4eecBF
         mHRA==
X-Forwarded-Encrypted: i=1; AL+hErHXptmnEHIfBZEDMH8cSNk/bqbl5gDoUwuCDMvq7dTU9zcRQqkUasZFblORLZfVQxk/1HM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Oa7x5WGMtmdo2s9SZGjg9x08l3yAxfz01y07rtDtOClLQVnUs
	uooFdO4yAHky0PyZJorfojxYc0N81/0KKZJegUXSZYN9IKEHZbKegXUwLm+yWQv/xUI=
X-Gm-Gg: AZFdTZdJH6vrhDE3OSpEArEjFhDJcMaBo4zsRfS0azY1un5okQHZjhMy2JL5R4hqlFq
	E9V+GQoQKZExd2CVeA+Vf5taGKbRrb/3iYOlkzs9tpthndOyTHWiMUtv/HBz4JfPZkQlC01n4XK
	WBWq2JW712MNgXTn1lXkh3weEIsxbPP6w3YKc8kLxfGgwZZRjApLB5Bou+uR1osMIG9X93NXYOT
	5hcGga9eOexMQhojU9PvNhjGr5ABs8HK66WZ3RT8fA6t5ea6p0Wop/d4Xu8FbO9xSo0pgWC58Om
	Yj0CZ5pgVUIMaYc41wiarHiEr8QGG/uExxlRqtWAHq++kyjLEm5Z3yN15dQaCbUqo3+Y5ZdasWU
	8GvbjbHA2ahPctWKj7BN49QA3crlzPhP6GzbmDCeQQW9M2FJvXaF0lG6YMFdHJJIiEdnC/IuBPw
	tHh0DEo9K3CE2endZwM2rL5K23c1H703YGL048wq7SuSInY4X7WUolMA0O8mEsfXvMoryVQYDju
	sZzS332M8ZkdtQBGPdERHL6PWtwZvdqpsT24ySgX4XU4nahpxDXgwVheMU4FWawgp8mvEFFJpez
	zHNDqfXJWI/iJkNpRoAILOP7sLj5eiLKog==
X-Received: by 2002:a05:600c:3acb:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bc0ed3419emr72078345e9.24.1796851521369;
        Wed, 09 Dec 2026 13:25:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1ad4125dsm3977995e9.4.2026.12.09.13.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:25:20 -0800 (PST)
Date: Wed, 9 Dec 2026 22:25:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Linus Walleij <linusw@kernel.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, mfd@lists.linux.dev, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Message-ID: <axnG1S3C390grrCm@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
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
	protocol="application/pgp-signature"; boundary="el4bikuzukvxbtgr"
Content-Disposition: inline
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>


--el4bikuzukvxbtgr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 08:48:17PM +0800, ShanShanZhang wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please rely on <linux/platform_device.h> to provide of_device_id and
drop <linux/mod_devicetable.h>. The latter adds a bunch of unneeded
*_device_id (and thus unneeded build dependencies).

I'm working on removing <linux/mod_devicetable.h>, so I appreciate not
adding new users.

Best regards
Uwe

--el4bikuzukvxbtgr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZxzoACgkQj4D7WH0S
/k5xAgf6A+myxtNTvyGsrR26lxdCexWGapF3/NnBaIk8x/JZ2FF/HoVdFnTXycCn
LGiqqVSuVHEK49FViVfJSI1+zGLJwDUWHAZpzZY+WRDrHUjhABviJxbnRFvXzrH1
wEwBM3Dd67R/M7TF6kTZ39IZ+3ZP877A6o++p6wyTdXlZWbB7YsKlc/NPVX6Bvip
ldQTMCuT1aeRnnie7EIqaVUwPuQWfiR9Y1gfupoNzc19ZLkF8d/6Dm/G/bp5zuXw
IbA4b4VLR8b66eggM7IPVAcZldgmTmOxU1owutzE/setMFvSQkpMETlV6eyhVZpC
Ff9uwoFnmVIy0n4nRQcOYC11Ez3LEA==
=Rrz5
-----END PGP SIGNATURE-----

--el4bikuzukvxbtgr--
