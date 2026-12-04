Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364290;
	b=bOJdE6U/+mAnHOf4nTo/YPW5ztgjCaNBSgVerwyXn4D2xiiQpoAFU4VagIbSIjxdxWru
	 9exPVsN42lIkMqCVc7iXgW0Wl4RgEX4+gmx7kGe5jazsyhk0pDjOhMPoh7CXF/uRbYwc4
	 68VHDG8mfmIQJ0fb1lsuQm/0l2vmXeKlaV+87krWWSL8SJOz9JfZGYot+zX61ryUFZIqX
	 79bLBv3vY3jKOhCTZsh3qtoDpqjsXiHlFuxgDbIy0zlHkCAQZE3+tDhCq9Xt3QNp9ROY9
	 wEjh6CWQ5uU6acIM9RHgP4pVHjzkcvocwUnVBAQwwBnVYXL01Vw0SQ3L8s4QoIxVKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FvykxZQ6eso3EM6vTKoqDvskLITOm8SP7gcqxdO4TEk=;
	b=UGQ9xu/+NYgCPgHoPtlMirbKZ08ad41ImRs3oTpyIW3wLSbyuu+01+mc2vn1JL29otgW
	 VGvOtfvrr8rVnuq2XQJYZ8oF1+a1VZZ8p62vIPVKu/A+YoRfCWwSiZS0v91KpH4Q3+XbR
	 /AN+IbBGDCJjY37nbCs3CZm3MZTiTiKfZOOxZ7jgiW8UNnSPxGmDbAQqsp2hRjquI+LKq
	 nsfeI82R3fiVp/DUJmj7xa+Cu3VEEzEuO2OXNVcONGp4cPIrz6/ZJoMhkGfYbMpd4wwOR
	 QyOAL1y9VCikjV0kFh8QGpOtEtZWyrdZ0ifb82+KPTn50t48oie1D38XvL74glQXUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlqMEx0Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFFB606A322;
	Fri,  4 Dec 2026 06:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlqMEx0Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBE71F00897;
	Fri,  4 Dec 2026 06:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364290;
	bh=FvykxZQ6eso3EM6vTKoqDvskLITOm8SP7gcqxdO4TEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UlqMEx0ZyMxnYq2MIjqVau6izn6UKFDv6GX9xFVCLH4MY1kAnsjXdW5JFIArYaVBd
	 Jzdfbe2q33jTqaDkhA0z+GUH5x60jX16ujh3i+PFYFzJBPubGa1iDa0PWbG+5D4O9f
	 4B4oachZUNasDvURs72C+BJOQch85p0mgDDpMYqCjkTe23ftxUMVluD/kQ2lp+ps5j
	 j4E1d01oAfX6vQqHd7RL5pOmLdF8ZWlq8ptrui9GMxSntSD9smmLVsVvyKRB5coluE
	 6p1Pgqi589qVcNSPIXtIxwqqLqY+2dIfTweMqSYrWA8TZTK3XUWDc10ysNAl3y+BH2
	 iKAKwWG0b90rA==
Message-ID: <sashiko-outbox-249179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] mfd: qcom-pm8008: Tolerate missing interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204-pm8010_i2c_support-v6-8-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-8-55c4146e1bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:04:49 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: qcom-pm8008: commit message omits skipping qpnp-temp-alarm
  without IRQ
--

commit 4a2e7534748c2326f779330791b6ccccdfd22abe
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> mfd: qcom-pm8008: Tolerate missing interrupt
>
> PM8010 is often wired up with the interrupt pin tied to ground. Only
> register the IRQ infrastructure if we have a parent irq.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
> Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
> Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
> Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607=
OA)
> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3=
607OA)
> Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

[Severity: Low]
Should the commit message also mention that the qpnp-temp-alarm child cell
is skipped when client->irq is 0?

Besides only calling pm8008_irq_config() when a parent IRQ is present, the
patch adds pm8008_no_irq_cells and pm8010_no_irq_cells to omit
qpnp-temp-alarm and its IRQ resource when the IRQ domain is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pm8010_i2c=
_support-v6-0-55c4146e1bd4@oss.qualcomm.com?part=3D8
