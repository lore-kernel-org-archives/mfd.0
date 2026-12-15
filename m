Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338986;
	b=LfHbg61tBWWbAaoAUB4dQmqWyU6j+Lv3aizIdNhM5Rt7mTtzHT8TtxxhJu5U01C3sXus
	 1HRa3J/S0/s4m9558XtB9qZT4UiJ6P8siGkyxdm0N0jiwgbZT9o1tjRnpLFFWWKJiAu/s
	 M8jgFMjvwcfZZD+ef3vF4xQIqrchb6ezZ8cazw0DYiv8YVw0Gsz1MGbO07yB6ycwf9Rcr
	 2g/pzOq6Lc4aZf5iOxfUXJH07nznAVgndEtvaafi59cJl/2WBYfCD0oFygscRDamwRHVf
	 Q70D7Gj9CMhEC7IIlV/hCy35n54EUEuZnGaeZ5qynlVDdFmvOiA1BwOWrKXn6bf5Glw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338986;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=Keav5gqdh8dCvIXUsRCdq2Hcs+9ubehl907kagXwpO8=;
	b=t5QCdb7RNdiPrgmDWm0doi80Vq9EnLXWWKuja4H2rMdggV9GWdtBiZMFxLqEXqkKF/BZ
	 02IMfmYulEAaQOWsDRLWN2zaeupPUjHG0c7AnfeekYF0nXLoGM3P+VItUttapY7oEphR+
	 2LWogoAMoscdxpziySN5dBg+GBSAM8uxD5647bXXE4uOV2Acp3t/Dm+VHhZv+pDAOm41+
	 Qi8MS4ScI2TPd9Jbayt653QsQyscLgOOkXIr3ZOWSpLkpbZfUUmleL0XjJjGlMD1M9YQH
	 lJLLHbQ5q82kasdg2qqTyaIzF1hOZMRMBz4PZ5/DxzyXA+buwrJSR5MLlJYUycW/u/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JCP/t5FM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366E7606A31D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 12:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCP/t5FM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56E9E1F00936;
	Tue, 15 Dec 2026 12:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338985;
	bh=Keav5gqdh8dCvIXUsRCdq2Hcs+9ubehl907kagXwpO8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JCP/t5FMsg9NC1qfMrQHeTTen3eCHihcEDqKodm6D8Wt4DeviRW8a5iYVrD3+Vqb5
	 u4X9DJhKqe/CaC/XbzSx3+R+mAS+PAFy7EDLK/ThE/4CVojkL/yDloGFwiHoU8TW+J
	 rjr8EZTJnmn2u0HH9GjPgX4i2Js2nHVIu9ThDJMS6tQaAF4UqkTZ7TB51Gy55Ytyt7
	 x9KRn2VSwJlmFOJ0nLchcnARKISy+GNZQGRBC/iqQu20naDbbWcUw2BW/Qn8j/tw9X
	 fPbVxjjN092/9J9DCCI/hasBRmKAAl9goEIqLVQD1lUAFlWCQxmQnporBwdg2GQ3aw
	 z4tjP5n266xTg==
Date: Tue, 15 Dec 2026 12:49:41 +0000
From: Lee Jones <lee@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: sundar.iyer@stericsson.com, linusw@kernel.org, dtor@mail.ru,
	sameo@linux.intel.com, jg1.han@samsung.com, mfd@lists.linux.dev
Subject: Re: [PATCH v2] mfd: tc3589x: Fix resource leaks on probe failure and
 unbind
Message-ID: <179622725529.84330.8596987992792190039@kernel.org>
References: <20261202155548.241950-1-fuwh1120@163.com>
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
In-Reply-To: <20261202155548.241950-1-fuwh1120@163.com>
X-AI-Review-Draft: <20261202155548.241950-1-fuwh1120@163.com>

On Wed, 02 Dec 2026, Wanhui Fu wrote:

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
> Link: https://lore.kernel.org/all/tencent_B020C4282210FCEB4C140D22B8A5E7C4C307@qq.com/
> Link: https://lore.kernel.org/all/20260921104730.354304-1-lgs201920130244@gmail.com/
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
> Changes in v2:
>  - Use devm_add_action_or_reset() to clean up the IRQ mappings
>    and domain. Thanks, Linus!
>  - Use devm_request_threaded_irq() for the parent IRQ.
>  - Use devm_mfd_add_devices() for the child devices.
>  - Remove the unnecessary remove callback.
>  - Change the commit message and Fixes tags.
> ---
>  drivers/mfd/tc3589x.c | 47 ++++++++++++++++++++++++-------------------
>  1 file changed, 26 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
> index ca506c157bde..05a3036dae78 100644
> --- a/drivers/mfd/tc3589x.c
> +++ b/drivers/mfd/tc3589x.c
> @@ -232,6 +232,20 @@ static const struct irq_domain_ops tc3589x_irq_ops = {
>  	.xlate  = irq_domain_xlate_onecell,
>  };
>
> +static void tc3589x_irq_exit(void *data)
> +{
> +	struct irq_domain *domain = data;
> +	unsigned int i, virq;
> +
> +	for (i = 0; i < TC3589x_NR_INTERNAL_IRQS; i++) {
> +		virq = irq_find_mapping(domain, i);
> +		if (virq)
> +			irq_dispose_mapping(virq);
> +	}

Nit: New for() loops should declare the loop counter internally, like:

for (int i = 0; ...

Also, please move 'virq' into the loop body, or pass the result of
irq_find_mapping() directly into irq_dispose_mapping() since it already
handles virq == 0 safely.

> +
> +	irq_domain_remove(domain);
> +}
> +
>  static int tc3589x_irq_init(struct tc3589x *tc3589x, struct device_node *np)
>  {
>  	tc3589x->domain = irq_domain_create_simple(of_fwnode_handle(np),
> @@ -243,7 +257,8 @@ static int tc3589x_irq_init(struct tc3589x *tc3589x, struct device_node *np)
>  		return -ENOSYS;
>  	}
>
> -	return 0;
> +	return devm_add_action_or_reset(tc3589x->dev, tc3589x_irq_exit,
> +				       tc3589x->domain);
>  }
>
>  static int tc3589x_chip_init(struct tc3589x *tc3589x)
> @@ -287,9 +302,9 @@ static int tc3589x_device_init(struct tc3589x *tc3589x)
>  	unsigned int blocks = tc3589x->pdata->block;
>
>  	if (blocks & TC3589x_BLOCK_GPIO) {
> -		ret = mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_gpio,
> -				      ARRAY_SIZE(tc3589x_dev_gpio), NULL,
> -				      0, tc3589x->domain);
> +		ret = devm_mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_gpio,
> +					   ARRAY_SIZE(tc3589x_dev_gpio), NULL,
> +					   0, tc3589x->domain);
>  		if (ret) {
>  			dev_err(tc3589x->dev, "failed to add gpio child\n");
>  			return ret;
> @@ -298,9 +313,9 @@ static int tc3589x_device_init(struct tc3589x *tc3589x)
>  	}
>
>  	if (blocks & TC3589x_BLOCK_KEYPAD) {
> -		ret = mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_keypad,
> -				      ARRAY_SIZE(tc3589x_dev_keypad), NULL,
> -				      0, tc3589x->domain);
> +		ret = devm_mfd_add_devices(tc3589x->dev, -1, tc3589x_dev_keypad,
> +					   ARRAY_SIZE(tc3589x_dev_keypad), NULL,
> +					   0, tc3589x->domain);
>  		if (ret) {
>  			dev_err(tc3589x->dev, "failed to keypad child\n");
>  			return ret;
> @@ -409,13 +424,11 @@ static int tc3589x_probe(struct i2c_client *i2c)
>  	if (ret)
>  		return ret;
>
> -	ret = request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
> -				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> -				   "tc3589x", tc3589x);
> -	if (ret) {
> -		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
> +	ret = devm_request_threaded_irq(tc3589x->dev, i2c->irq, NULL, tc3589x_irq,
> +					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
> +					"tc3589x", tc3589x);
> +	if (ret)
>  		return ret;
> -	}
>
>  	ret = tc3589x_device_init(tc3589x);
>  	if (ret) {
> @@ -426,13 +439,6 @@ static int tc3589x_probe(struct i2c_client *i2c)
>  	return 0;
>  }
>
> -static void tc3589x_remove(struct i2c_client *client)
> -{
> -	struct tc3589x *tc3589x = i2c_get_clientdata(client);
> -
> -	mfd_remove_devices(tc3589x->dev);
> -}
> -
>  static int tc3589x_suspend(struct device *dev)
>  {
>  	struct tc3589x *tc3589x = dev_get_drvdata(dev);
> @@ -483,7 +489,6 @@ static struct i2c_driver tc3589x_driver = {
>  		.of_match_table = tc3589x_match,
>  	},
>  	.probe		= tc3589x_probe,
> -	.remove		= tc3589x_remove,
>  	.id_table	= tc3589x_id,
>  };
>
> -- 
> 2.25.1
>

-- 
Lee Jones
