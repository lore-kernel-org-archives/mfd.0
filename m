Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308259;
	b=M5YOkBs42dynymjIWITSOgOpB8wd48MdeoZ2/T9lvDW8x3pYIjEnKVThAQnaX9thx6iR
	 /bPdUO5mXXYCsivAfxI+XvQdK8kWGil8fVOGHz/VXEOGhsfkOCDv0GJjfBfdGlaEVgKku
	 pgSIhP60FfYjN/xgxHI1DXWAHJnd59pQfBNYBjouqSWF4acxO7iJZxBiaZHJDzkpLbb4o
	 auykiXfdQ92HSoGz1Y/nqWACcUOOvudbPVgZ9CrdWXA/zmGlU6wtjGMvvJlwNH9sI3nwk
	 6MwbTGcCY9VzvXgWA4i/nsUkRARhrvKWgzLJCckTWWZOVLfpO9EC2JfNsD82skFc3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308259;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lp87XJJWy8IfAvxCikGo1zR7mjJgeSHG/VsbJPAq2WM=;
	b=v9kI+sx+kB2VWGYvMNyHtPAVlvR8hHUmTFDUwX4YrIBqboKm8ZPQnnvUDlNcw1fOk3v8
	 7vuAYh2gW5gkggklKtsR2koJxRjzMUC+r5w3X40Q+nG5lBgArSnvGHlfqFBYJfwUqKWs5
	 jaoFiisKw/GxAXqmTFRRfBb666AyHS65tjYWyD0GEwEmymVUuItpL5aMxIFbtKkkvQcxG
	 7a1GkqljiHZAeec8KhqdQD8c/nLV6s1OtAdRsz00tiwvBCC9Mi0yxDyNSbNv99XNqqtma
	 sC/diUVBmPAZJ5gvT8XtUpJaFu6dDLN/Y1TcNhriRC110G6PRNU/HNOF0LjnE2xwFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs3PVZpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131F1606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 14:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs3PVZpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06251F00898
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 14:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308258;
	bh=Lp87XJJWy8IfAvxCikGo1zR7mjJgeSHG/VsbJPAq2WM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Bs3PVZpTcUslHqxZM54A1iWaJ7f+EMd15l2FN5X6o+XQgmit+IVYYWVdP/gAzqCDN
	 zdZM3iuzHRUkb0M3FBV85U/3IMrjhLOvqM+BLOaQZUQDuT+zkRcHGJcnseal8emNdj
	 +w7xBS1cQvJXndVZEpszTTa7FMnQ3f1t3RsJeZbvxaUgQPZobAUvVQr/rb8NktVKQQ
	 GjqU+NgDLiqR/Dy74gdyw0VhbtuNtIT0vIabEJc9NeYFNb2HarYNQ+M+s0zLEjf8W4
	 3XoMYgr8pAMh+n97UE8GTXKxTfGjXObr43BiYhNRtajwRg9zh5f5P56bx8y8f+GMS2
	 zI5c7SkjimroA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c335ff461aso4057789e87.0
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 06:30:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFO4GvcpDEEUjz7cQE9gkLPhXyB0guX91uUmFn1kJCYNJ5JkSlTFc/7oExVw4HyTm3RX/M=@lists.linux.dev
X-Gm-Message-State: APuU4Z/GybJgZpf/1UkuImt9KKZhDX7kjiB3nSeg5XVt8KN7H4WRa/7D
	aN//qHz/tIbGwuaVlpIr2TnTpCS+YibGUEvCccWLmUMcpJlT0maApNLVgpBQf1rMuffzhAru6SP
	zzhaGYZLltAMFiZSjR+zjHUnDxhY+jq8=
X-Received: by 2002:a05:6512:a93:b0:5c3:7a30:ae30 with SMTP id
 2adb3069b0e04-5c37a30b03cmr642374e87.15.1796308257541; Thu, 03 Dec 2026
 06:30:57 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202155548.241950-1-fuwh1120@163.com>
In-Reply-To: <20261202155548.241950-1-fuwh1120@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:30:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLn3Y7j63vzETTa=3-Tw106ytYmmnf7w=jvbuiO=5Q=OAQ@mail.gmail.com>
X-Gm-Features: Aa3M54pUP-y6XGUVGLK5J-fYlzGBEcbj9-fhYJE0XmHdYbMbs-s0xnJvcErIfGU
Message-ID: <CAD++jLn3Y7j63vzETTa=3-Tw106ytYmmnf7w=jvbuiO=5Q=OAQ@mail.gmail.com>
Subject: Re: [PATCH v2] mfd: tc3589x: Fix resource leaks on probe failure and unbind
To: Wanhui Fu <fuwh1120@163.com>
Cc: lee@kernel.org, sundar.iyer@stericsson.com, dtor@mail.ru, 
	sameo@linux.intel.com, jg1.han@samsung.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:56=E2=80=AFPM Wanhui Fu <fuwh1120@163.com> wrote:

> tc3589x_irq_init() creates an IRQ domain that is never removed on
> subsequent probe failures or driver unbind. The parent IRQ is also
> left registered if child device registration fails or the driver is
> unbound. IRQ mappings created for the MFD children must be disposed
> of before removing the domain.
>
> Register a cleanup action with devm_add_action_or_reset() immediately
> after creating the IRQ domain. Use devm_request_threaded_irq() for
> the parent IRQ and devm_mfd_add_devices() for the child devices.
>
> This ensures that devres unregisters the child devices and frees the
> parent IRQ before disposing of the IRQ mappings and removing the
> domain.
>
> Fixes: 09c730a488c3 ("input/tc3589x: add tc3589x keypad support")
> Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
> Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
> Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C=
4C307@qq.com/
> Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244=
@gmail.com/
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

This looks nice!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
