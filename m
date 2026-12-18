Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577210;
	b=YpzbPokhfk17alcwxEpVKSmqDWdQYA0FMTz/IzA8yww2Cu4aLl/VKezUTGT2dYPsB+0f
	 /yog8pN7rtkDwHZAMq8KbflGrumzNA7ceaSJ0EpiZIQyaVYcwLclr8ZGFyOZvToTTuJaD
	 sNrlKpkAUbYULNeHew+cfhXYrNdQaXq8UwaJ7TCIWnI7Q1YlVoTY+dl1oYux/pAOixZIe
	 YO3zFQPpra81gS8h1aXcRZFKBArBCRi7OLSevGFvw88R5jrjmNr1QfiTM9axS2Io/jSGf
	 4fpKwbqG5uQIHF+kPV9vrMysGxLyihBYfUeVMYeOPJ5v8dYOxc5jz3Q0TKmoLuwqVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiBPCcIoVuPeDQCexzuFsaD2FmPPRBhn11qkhJvdYoM=;
	b=K9/w9Vcs9cDXRgwPH72Kez42PcFPeJ58bZoBjvbZd/bNLpTrmwzVJf28KEhk/cNhqJ3S
	 t40hQQfNtiA+K/0fKg4fPjuSSTJhL2SOQzpOx/QuGoChkVw58rBgU3dIYcQIaezOO9C0K
	 b9ANuZKJpUbsrgGNmsKqa8mT1zWpX5Vnc6/0Jba3YySwS5cdZBsLGIIH38L3MSw5ZdSGQ
	 wi14d+h/aUCv6Cc2NM8/uQoUITXlvoBrHCSEck0+EfVvBWIVRzx+G3GA19fK3kDidPy1v
	 gCp2idyH5cSpF3Fz3hpRwaR1aU8Xx2OwGoZfnDJKMHuF77UdfXVVzEnjwlDRuzbVMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcIeuhb6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC861606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcIeuhb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC611F000DD;
	Fri, 18 Dec 2026 07:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577210;
	bh=WiBPCcIoVuPeDQCexzuFsaD2FmPPRBhn11qkhJvdYoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bcIeuhb649k0S4TWmG0KjgKqPxpU7VH20zswSbxj/FF2pwTQwh1UG/uOdp6zo+bRo
	 c4E5a1rVuG6S8j9csagDNgut9dVNtUldo9/gmiq5fBDAMMR6Nd9Sn3WVzgKIF8uvMK
	 V9S2ydEJs74JH3rblXWfEC+uBF5G/UD1kHTs6Le59bcuw8ZRpIVyuMzVKx6oy5cQ2f
	 1BYEbhVknAP8U1BuwxIMQlqXwLkKcYYeeQK1yK1DwZdOzDcfc/duq0vLpBilmz5nE/
	 L4fofymSP4CchpAV3Quist+RQxl5dzzaAjsCA7fwfwxcMIrA9tcPrz5k7lRowAmByM
	 mWjcHhEIVKsLw==
Message-ID: <sashiko-outbox-276861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 02/11] i3c: master: Fix firmware node reference
 ownership
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-3-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-3-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:00:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i3c: Fixes trailer cites ee170021bee1 instead of 3a379bbcea0a
--

commit 764e8042224a1b81068cfb594eb8e3166114ba20
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

> i3c: master: Fix firmware node reference ownership
>
> A boardinfo entry stores the firmware node of the device it describes and
> hands that node on to the device in i3c_master_register_new_i3c_devs().
> Two reference counting bugs follow from that.
>
> device_set_node() does not take a reference, but i3c_device_release()
> drops one. The device therefore releases a reference it never acquired,
> so the node is put once per device registration.
>
> The reference the entry itself takes in i3c_master_add_i3c_boardinfo() is
> never released. A boardinfo entry is allocated with devm on the
> controller and lives as long as the controller does, so nothing ever
> drops that reference.
>
> Take a reference when handing the node to the device, and register a
> devres action that releases the entry's own reference. Register the
> action after the entry is allocated so that devres, which unwinds in
> reverse, runs it before that memory is freed.
>
> Move the reference acquisition and list insertion into
> i3c_master_publish_i3c_boardinfo() so that every publisher of a boardinfo
> entry gets the same reference handling.
>
> Free the entry when publication fails, so that a failed publication
> leaves nothing allocated and nothing on the list.
>
> Fixes: ee170021bee1 ("i3c: master: Use unified device property interface")
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>

[Severity: Low]
Should the Fixes tag point to 3a379bbcea0a ("i3c: Add core I3C
infrastructure") instead of ee170021bee1 ("i3c: master: Use unified device
property interface")?

Commit ee170021bee1 ("i3c: master: Use unified device property interface")
only did a mechanical conversion from OF to fwnode APIs.  Both reference
counting bugs were already present when 3a379bbcea0a ("i3c: Add core I3C
infrastructure") was added, so pointing at it allows stable tracking to
reach older kernels:

  Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D2
