Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416033;
	b=DiTM0Sja3er4T5y1SfH1+CsnRW7uEORbBeI63zy4An35n64ZqagmflVnRhFDLyiSefTi
	 FADWVch557uULXFBFew/XBazSy9qv2W1FLp9L4fumIqqbSq9PfZrNhlksgpkGXic/sdRI
	 DBYYKw5UF8GlJWYG9H284pSkpdwsEt6wU0geWRlg1ZJZwgErdkMBY1XWfgBl2RlBbAwaP
	 yh8OPKGzKGLNHGV5sAjFaseRNXEXmmbTJ5aiQ56gjpLQYHceRRxT7KqpUniAHfWAVD62a
	 0oUw4WKRJMMiaovSVTAfbK7fMeI1bKroACMFVdh9uczpNeW1jcb23cKqELxGEn+RJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2JagPfSnn3Dvf5xG8I5Mijf8UWexIkB2w1YWWEHF/Mo=;
	b=y2+rdvvtJ8rn4D4CpyH/qSL2UmYPZx2wNnSmSnUlk8u6b+faLckZwZMWprzr+1KIfzg4
	 egfTe/vP4Q017prgUT98418HaTnRh17YK1cyxwSNmsNGvCa/d/LqmrCg2q5OX4kFl/88i
	 PD60b4ILsKCrvfc71C9COhLS6IfHSDv7ExYQrMG1CnzDurBkrsxdxbrJbWtv4/20a4yC/
	 e7nPZiMbpTdZ9SFO/1kFaoLTAMeJDZD3wAy+PWSAUjjHey1zGPeNGdKId9jj0jQVSLUKP
	 E9wcxOxOPXijdaNG/m4TdAfxKgpITHbakhURrKVdDLy/uJ4nuEoDBGOxXtyQt9m9hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ5VpIR8;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A38D606A330
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 20:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A38D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ5VpIR8
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5adf7eacdso451499c88.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 12:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416032; x=1797020832; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2JagPfSnn3Dvf5xG8I5Mijf8UWexIkB2w1YWWEHF/Mo=;
        b=ZJ5VpIR8624AWNnnDZm1qFX84MEXapNaF0Sto4M+2x9hQmC2Rs8T8qCSqek51JpEbg
         Y057RjqI2SwmfmPOMlnb6IV+h76wdGjG9EDsA9ZTu1BiUvvXYnJE27KSUwul13MZoSVA
         muRZUQSGFhHsQztGzD6WtA8kXvOubLTXGmfeGGGW3HTxMfQ5H4mPLTLvqbVoRuh7cIbW
         wiJZTUKrGxSpTkGNu616gOuMvDpQz8KdWBzmUFrtOsA3iNTr/Mg9cRg8jZQ9KwvoqYj4
         4mDAFY4/6Y48/tjL6mQt86GmgcMFk0bBeSNJ9Ry6vClFsk9JZYrThMvoGOgel50KDqow
         PzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416032; x=1797020832;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JagPfSnn3Dvf5xG8I5Mijf8UWexIkB2w1YWWEHF/Mo=;
        b=C785bYwoVoH/ULzQ0rkJTLdD8s4WqbPw5REHBmu/oyuCD9LmQjApcX7CtygtEN+qhl
         /JOqxhiXOizlz0Hxnt3eDUSndURmA3lX7W4FkwrBuMnDTJss++lHArswVVDjhL3xa8vS
         e0YXCIXrWDr3p+imyYvfzub0lVXmhnYptllX4+NhxsXQNGMwDINOCrFu38WYq6wXNlEG
         KITLrsgEdpynwM1+AGjkwFPtNl/va0vKbFT+ahVEWm2ra2gHnVqc0+e/mMEqeVTOEfcB
         DW1sT26wQ2vIMeJ+CVpB4K7wnr5FUG3ZSOWFFn/sDVeULmjCvPlQloKRIc1e5dgJXnWa
         Kawg==
X-Forwarded-Encrypted: i=1; AL+hErGsBEyLRSZqS5CfE+b7zYnnqtIAdoyojsOP1kq0db9ZztFPy4vgtp+EBsABBMYV32NB54E=@lists.linux.dev
X-Gm-Message-State: APuU4Z+IC+PoIURvM9rtYS3sqtlMHMc6jSiY6cnMrWm7YgxtM/BK9W7w
	hgZuFgbmy/p0G/m+PJr9Alg4eX+/iUkSETXSiUCgx2e/fwOmSsLge0kg
X-Gm-Gg: AZFdTZerNT4wQVHyAjI0WOnTYD/wN7wfuRinAxcLf6o6flSvHWEpG5NVX1ajICzVNaJ
	b1dnXmMgYUE8cVjuRMNHChaL0IJnXBT/uVZvT7eoB2ydwEfvgXeAaflvQTVDbln3d1yLy2vQ92W
	lvD+Rd8oi3ZOE9q29PKroOV8pxLB7NfoGgXLeOGjgwjUUGEfT9LwzzhrAp87E3Wi1tgqTFkcstf
	rUaSGz8s+WfmvPunCQv19bjtKbh5r49LCAjxkAPGoJZxAma2gV+aRIxEJxjUTx5y3TXxpUs/6bE
	dYEZqk7AOdu2rHJWPsq8P15qQtmgEyaHZGlpBr0Xqxn5NqkoEXfPn5x5QY3tObEWBeV6qGAwmhU
	/u8h1cL6aFbw/7g390vaGV4w2wOsQeAhSFYz1bzl7m9i1VH7Qy1olUF6JuX9ctHWjw29zckRif3
	r1u7eX5I1ukgVNNzlYqNl6GSo+ynHews9JtPpvCIGHxZHz8setw6wUfL/4JtmQMGrVEKeTzGy4Y
	KfX9b/8JGB2BE3/35DK+hmvcu8scb3nGwB6K2g8oE0ZdltryoW+Clx00nAX8MqnMNi0fKrly8OP
	lQzgY0RwBBU6/xN9qutnmb1can/NmxbvOCzstlMPtsqTiOPVRkN/uDYgLkZKaiuDWmJu0Q==
X-Received: by 2002:a05:701b:4590:20b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1b5d7114170mr2564609c88.22.1796416032333;
        Fri, 04 Dec 2026 12:27:12 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm9482218c88.7.2026.12.04.12.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:27:11 -0800 (PST)
Date: Fri, 4 Dec 2026 12:27:08 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Cesar Cibrian <cesarcibrian.ai@gmail.com>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Danilo Krummrich <dakr@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axMh5IiENa75aWem@google.com>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local>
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
In-Reply-To: <axMgrE_z6sGNbMg2@ashevche-desk.local>

On Fri, Dec 04, 2026 at 10:21:00PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 12:12:00PM -0800, Dmitry Torokhov wrote:
> > On Fri, Dec 04, 2026 at 09:47:14PM +0200, Andy Shevchenko wrote:
> > > On Fri, Dec 04, 2026 at 10:16:05AM -0800, Cesar Cibrian wrote:
> > > > mfd_add_device() attaches cell->swnode before calling
> > > > platform_device_add(), but mfd_remove_devices_fn() calls
> > > > device_remove_software_node() before platform_device_unregister().
> > > >
> > > > If the child driver propagates dev_fwnode() to a sub-device (for
> > > > example, i2c-designware sharing its fwnode with the i2c_adapter
> > > > device on Intel LPSS), removing the software node first clears
> > > > fwnode->secondary while the sub-device is still registered. When
> > > > platform_device_unregister() subsequently tears down the child,
> > > > software_node_notify_remove() sees dev_to_swnode() == NULL on the
> > > > sub-device and skips cleanup, leaking a swnode reference and
> > > > leaving a stale sysfs symlink that triggers a warning on rebind:
> > > >
> > > > sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'
> > > >
> > > > Move device_remove_software_node() after platform_device_unregister()
> > > > (device_for_each_child_reverse() holds a reference on dev throughout
> > > > mfd_remove_devices_fn()). Because acpi_unbind_one() calls
> > > > set_primary_fwnode(dev, NULL), which skips clearing fn->secondary
> > > > when fn == dev->parent->fwnode, also clear the parent's secondary
> > > > fwnode when the child shared its parent's fwnode so rebinding does
> > > > not fail with -EBUSY.
> > >
> > > I believe it's a local hack against bigger issue which is discussed here
> > > https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/
> > >
> > > I Cc'ed people from that thread. Meanwhile, can you test the proposed series
> > > and confirm if it fixes your issue or not?
> 
> Dmitry, thanks for chiming in!
> 
> > My series will not fix this on its own. We still need to reorder
> > software node removal so it stays intact while child devices are being
> > torn down.
> > 
> > What my series does fix is the shared_fwnode/set_secondary_fwnode()
> > workaround in this patch. Once device_del() unbinds the driver first and
> > tears down i2c_adapter while the secondary link is intact,
> > set_primary_fwnode(&pdev->dev, NULL) sees that pdev->dev attached the
> > secondary node, moves it onto pdev->dev.fwnode, and clears fn->secondary
> > automatically.
> > 
> > Also, on non-ACPI shared primary nodes where acpi_unbind_one() does not
> > run, clearing dev->parent's secondary fwnode before calling
> > device_remove_software_node(&pdev->dev) makes dev_to_swnode(&pdev->dev)
> > return NULL and actually leaks cell->swnode's reference.
> 
> Hmm... Does it mean that your series fixes the issue on non-ACPI cases as well?

I was trying to say that I think Cesar's patch introduces a leak on
non-ACPI systems...

> 
> Cesar, based on Dmitry's answer can you apply his series and develop the
> missing piece on top?
> 

Thanks.

-- 
Dmitry
