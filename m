Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151390;
	b=hFfg0bQf8J60PwbzdhFL9EqymcogzzGWKDnyJLZhqyLpC5AJCEr3+fMeJcdciAGEqrfH
	 1Jt5Qy3oY27VXFWy8VgXZy223UQKC4Z9GtgiXxOzPKai5hHqjxTp+HRHXryadjNBUaIRv
	 s/uIv7OR3fkIfbxrHhIyPdJg0nZ9sGJC/+FHl8BGpAcBSQ6LI84fQaQ5Ex80GjOqnyR+C
	 E2pZooWcy9meuFfL/08yTNaBnySMpVDgd+Q3itgXuir8jsXyKMAX7OHnjy2IGhpyRXbZp
	 wmj0bac6lX/zDVOs9tZCyysScF8AgMJFSfR/RZ99Z9HYa39NFEHR68pXJJEDAGZmbjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151390;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7f/a4NYsy7fSAMwcEA0GV/Dti9aTnh78gEZ0vLUJSp8=;
	b=bEsQ77jGIytbWTpMfl0iH+qHurGomdYirmJ3QKkt7KRy5R/UrI5j76DUworAMnDbdhE0
	 COx3NqhdwLibG0AwwL9DET4kDMD7VVxULsIlZfJtvh9JUmRKmJVvtAAYifaiwe0E/w+fV
	 RCw8eVf8ykKCo24RqaBHatn/whvblBvQQZsVpOmmrICQ170vABGXhBVfTtU/uSzq7CyEK
	 3PlM8kVCJQqH3uBKTWYSgW3LufxW+XA3pwTJspf/23IjCPnFAf6+ag/RdNjLUD6v3UmKv
	 FEiLS+7ItSzjwsymLr28sa0TNH91G6tiOZx8azGdyvVt/FLInAwfYjboeCW+Yc/Vi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwrZRiq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DF4606A31A
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 18:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwrZRiq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C2E1F00897
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 18:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151390;
	bh=7f/a4NYsy7fSAMwcEA0GV/Dti9aTnh78gEZ0vLUJSp8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KwrZRiq9DK2l0S9I0LKUgoNV1WoQ4CcYNzj4xj1h63pC4SewTRK33/NHCj99nifAm
	 HpkSewHcfYNLDx+wLz8Gsx4/6/rtUzX9ZqzurKbA3cs4GADctvXMija6g9kyIudXrg
	 6EaBp2DIvbgDhh608uP6y9Q742gmWccS8lo3MEf1EOxtVDGkqs30r3YQLkw4KFWZ13
	 RaNwYhTDuieeUJvfcarWsYXRS0Kob15WerYPGEV3t3tnOESGL6+tokY3LBLqa4K7a5
	 MsRpK2SFnk7NboAwVIHwy4q8CNr1a6Tyijlk4e4V9h7qPYSNEUEahZLc06Yep+rHYi
	 RH5ZQW5QDyW3w==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1a3374400so9846017e87.2
        for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 10:56:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFA7ecv+z47p/qfw2CLaum5ZHJ1P7fAgQ+4erAeFh7Fp2XWRpk0bbegSD1o4+Xt7aPOL4M=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qtrKwH9tM2VRNJg5CWgwCyF8kfDBOG0F95qQKYMclLnvFZiLv
	w9NrA6y5IFO/a+X7ES8bxC2zcMzytCPD+uNx94s9vMAIV65mese0v/WxsqLB5+pVJLrZ5Ng3kLv
	ezEPTGoR2vrQ6pqsUIRTj1icA33fVD7w=
X-Received: by 2002:a05:6512:1102:b0:5c1:57c0:50a with SMTP id
 2adb3069b0e04-5c1bc6803a3mr12061816e87.6.1796151389097; Tue, 01 Dec 2026
 10:56:29 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130080146.2338022-1-fuwh1120@163.com>
In-Reply-To: <20261130080146.2338022-1-fuwh1120@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:56:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zLAsGM=jQPWF7botv44C4wX_nx2ruC6SJd91ULbFGJA@mail.gmail.com>
X-Gm-Features: Aa3M54qv7lZ3_6-m46dHmQo1sddpoIOWQdBkUHR6xnsrwiFVe3Do5roI9JGpfAk
Message-ID: <CAD++jL=zLAsGM=jQPWF7botv44C4wX_nx2ruC6SJd91ULbFGJA@mail.gmail.com>
Subject: Re: [PATCH] mfd: tc3589x: Fix IRQ resource leaks
To: Wanhui Fu <fuwh1120@163.com>
Cc: lee@kernel.org, sameo@linux.intel.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wanhui,

thanks for your patch!

On Mon, Nov 30, 2026 at 9:02=E2=80=AFAM Wanhui Fu <fuwh1120@163.com> wrote:

> tc3589x_irq_init() creates an IRQ domain that is never removed on
> subsequent probe failures or removal. The parent IRQ requested by
> request_threaded_irq() is also not released.
>
> Additionally, mfd_add_devices() creates IRQ mappings that must be
> disposed of before removing the IRQ domain.
>
> Fix these issues by removing any registered child devices, freeing
> the parent IRQ, disposing of the IRQ mappings, and removing the
> IRQ domain in the appropriate cleanup paths.
>
> Fixes: 15e27b108824 ("mfd: Provide the tc3589x with its own IRQ domain")
> Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C=
4C307@qq.com/
> Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244=
@gmail.com/
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

(...)

> +static void tc3589x_irq_exit(struct tc3589x *tc3589x)
> +{
> +       unsigned int i, virq;
> +
> +       for (i =3D 0; i < TC3589x_NR_INTERNAL_IRQS; i++) {
> +               virq =3D irq_find_mapping(tc3589x->domain, i);
> +               if (virq)
> +                       irq_dispose_mapping(virq);
> +       }
> +
> +       irq_domain_remove(tc3589x->domain);
> +}

Call this using devm_add_action_or_reset()

>         if (ret) {
>                 dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret)=
;
> -               return ret;
> +               goto err_domain;

Because then you don't need to introduce gotos.

Yours,
Linus Walleij
