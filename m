Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507884;
	b=MltJo+jgb+AzDhXoYPYtNn1n8pnnj6o8YNh+43LN4WGfe0hox+1Z1QRcrJKBZghJXlQf
	 8HEbgjDBRIFU5ExqZD7B9LBwDFfKvuhmBR3UXZKq5CX99Iy11DSHL4Ca9otjKGsF+LlcF
	 utp9FyzGz6eMIPYMArCw2jrcMRt8hQQeRQCY67MGJthT2DjPbTgm0Z+kOBdjQthRMKRLN
	 C0jvSLjfFrMR0OM8Nj84zcN5FvfDiGTU9Ku8D75lgmuKHUu90wTTqqGWly/LehmLfWyXw
	 WwB15OAhVNSxHOL60itCt+nr75nfaHW5HEYmfKpt/DANzHSVVoLnMBHWyEKXBeTFMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507884;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5uNQWm4Sg9wQt7MNg6Vq8jC+DvPMNX5IEXs0REu3U/A=;
	b=WNrWMgrbCK7hP731WbsRXt+/3a66Wdo8q6UUwkz3ygxvD0Bqs43uv4uk7TvbG3qeGqEk
	 ZYyj0s/+ebcSRwdwrNQMI7qSqIwy5yV3FaMrRtrPoENN9TIbFdhlQ1Y6QfTcWUdPMlkdD
	 EHVyFMIZL4+2JTG2P/TKEcwncjk2igCA0TB2KrDvhRwKVBnIvHadnP0mvY/o3zI7N4cw4
	 qLQMzuyCiUijuQiqUzMQ1xSGv3KZTIeBOzRK7NygESecDWd2HgrKzSMeFyjH0rZczEY4T
	 X49DO0NeveBtAnx3bwaHD9kb3iGtq34ndkU1F2r9K1vkcJIPyJg+EACfCeA1zL7iY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDQSF1ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22F0606A32C
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDQSF1ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBB51F01564
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 11:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507884;
	bh=5uNQWm4Sg9wQt7MNg6Vq8jC+DvPMNX5IEXs0REu3U/A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bDQSF1ua9Z8ZU4XBf6KncStNPkSVA6yP+9roBc+BsK4XxL8ZHdEzFYGTudkvGIWqm
	 5CWBqzH/+V7uOn5iMuk1klvvwZCFlW67AHf56QqLCbOM4bEF6e0eUwKyZt90HzU0lP
	 83HQO9M23JWFghDtzOddX5Fo4aI4DRAKl3pMpXxcrqoOOliZOJLXzTUQc7cjCsGB3z
	 3hMODMrvpgtBZYmj5Clq/LxXRlH68C7oz9YlOGFG12DkMV6L640WnhSiOnhPwSp64A
	 P28Oph06KZHPJE4nd510lw/BNnt1yYjGhrbjCnGSrKItLaAM0iQgpEfEc5rNohXfMU
	 sJexrPaGaG8aw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so595610e87.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 03:44:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbLQOPNeiYBipTZxG88IU7AUw9BVrtFlOwvdojxgyK7p8MFGk+oJaY/TCN4tW3o/1i0LQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRwcdQ3Oep2fZJ2VA9Wj5n7UO+fIqyBJAwyn/LxLpS0Tx0KOug
	jurkzCJaZ7Aacb6PTs+81kBZy/i3a8Bi+TlfbvRVZkNe1voKoYFmQ7mIoikKZwilT6YJ6ke+qBf
	jj26aGvZh4pxWtZC0mMFm/cEXTqX96mw=
X-Received: by 2002:a05:6512:86c9:10b0:5c5:4aa0:1d42 with SMTP id
 2adb3069b0e04-5c55af2c158mr303667e87.44.1797507883279; Thu, 17 Dec 2026
 03:44:43 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217111934.3848234-1-fuwh1120@163.com>
In-Reply-To: <20261217111934.3848234-1-fuwh1120@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 12:44:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLk_wMmV9f7FwddRN-dyZ6iR-KrQ47gKLCR_ekWdTFGZ6w@mail.gmail.com>
X-Gm-Features: Aa3M54omdZEK9BABfMpTn3a0dpPdzVPrMZtHQI413FIcDula44xWWUZc18AaqyU
Message-ID: <CAD++jLk_wMmV9f7FwddRN-dyZ6iR-KrQ47gKLCR_ekWdTFGZ6w@mail.gmail.com>
Subject: Re: [PATCH v3] mfd: tc3589x: Fix resource leaks on probe failure and unbind
To: Wanhui Fu <fuwh1120@163.com>
Cc: lee@kernel.org, dtor@mail.ru, sundar.iyer@stericsson.com, 
	jg1.han@samsung.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:19=E2=80=AFPM Wanhui Fu <fuwh1120@163.com> wrote=
:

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

That looks nice!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
