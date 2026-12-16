Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416435;
	b=qh2gSZKOez3jsHBng3fPQcJniE8kVgSpSk7i+iCCUUvn3NoqfxqnSinndIes/VY/YDI4
	 tjHGtpDK5t/MlVldhEAfL/eplFzGFTxdh6dwKDZYykVf7JhNyElwiUifUCTO8W5M9MVho
	 oEc4HXB7yiX8OHVNXMm3q/bEh3dqNXFFq03O+vfDy3W2aaUGCeGVWkW+H9j5aXQHCILZC
	 W8n13daTOwlabX8LfDAFakZp1IQiphUaIoPbpd7c5H+3MUjwgoJI2TEwcZNOU4gUaJF8O
	 lU++CcEOzaE1338EsBrsWYo/zdFF2lPJP+P2JqcHnxRhKCJlOcwhTVKLIRcBQO8cBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416435;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o9lShr/EmoEUD2EFdP+duJtonyP7dK41M2UvdTPFn5Q=;
	b=DCFUr3Ct9iZby9WvFtGWh3HVeMbMwq1/8mUILBHVm2yf1b62tHN8Ca7c/vsOzmy2iAw5
	 ATGq+HzqsQdYHBz5WkJhxUeU4y/gklYCDeSG9Czm+y0ibrKyhJUkKQUEx5j8TC5xlToyH
	 ew676zeEGEoywA4Z55visplQBDW/l6UBPNTXE3u/0iTfA7kitAVNF5QDrTXHW1WqU65YZ
	 iBHPv8ie7UgfAxKf4MQ1OEEkIHc3bmb0pnTSBbgE84Vws83TeiR5lZD/fwN/taAbuv7B7
	 pl8aH+ICUNcrH6AVL1RzVq6DN2tmNMPUuhPLMVCHYaNcOUhw5R1pQ0CQ/NQUphgg02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KLfBVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 33B4A606A320;
	Wed, 16 Dec 2026 10:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KLfBVs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D76D41F01562;
	Wed, 16 Dec 2026 10:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416434;
	bh=o9lShr/EmoEUD2EFdP+duJtonyP7dK41M2UvdTPFn5Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d1KLfBVsjBxjcd7YOKZTrd5J4TIr31Cls3/H5p7+O91hNp7I5UqorpOJgVBb/92sF
	 9VET1T5j8HXDDnIeMRgOgxMuuu8vnZpMpCvTtUfZCysoXh4nW3Zsj2lllM90Xm2sTg
	 nBjGJKTuL3hfGxulay3Psj5HKp1ETVm2ZeUY+cf4X/+HAMISuwtLWw0CmJP2sJ/quc
	 9l5oyGXFTJvCQ07tBzymzsqKwAvfXfd6BWUEy6pQE+L61Rgt0y0h3ssxrAlYdCssJw
	 klHB1NGbR6irKTV3fCrBH9iLop2VGqXTd/FAWQ3XnrC6iIsfotKTaVh60gxgnlOn7e
	 JeCOUyn5sNuSQ==
Date: Wed, 16 Dec 2026 11:20:30 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
Message-ID: <th3ef237o6kymr4fbazh7xaknchv67nn6qvx7chlhmqfhyl6pf@du2nhb7vtns3>
References: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
 <179741278357.18224.1634271520004680559.b4-reply@b4>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179741278357.18224.1634271520004680559.b4-reply@b4>

On Wed, Dec 16, 2026 at 10:19:43AM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-15 16:19 +0100, Bartosz Golaszewski wrote:
> > Document the TCSR register block on the Qualcomm Seca SoC.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> > This depends on the series fixing the compatible for the Seca TCSR Clock
> > Controller[1].
> 
> Then please stack them together rather, so dependency will be explicit
> and Lee could ack it so everything will go via one tree.
>

Why though? This is targetting a different tree, Lee should take it.
This is not a fix, it's v7.6 material while the compatible fix should go
into v7.5. Isn't it what b4 dependencies are for after all?

Bart

> Also this would answer my earlier question about the missing TCSR
> compatible (which 1 hour later I found here).
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> Best regards,
> Krzysztof
> 
> -- 
> Krzysztof Kozlowski <krzk@kernel.org>
