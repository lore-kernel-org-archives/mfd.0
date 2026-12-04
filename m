Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415123;
	b=GbXbpeebLZTEKzEPwp+UswXWdbVo4BUMWZRoBJRi/GL3/n1SxHJKLVMOct4hoIzNAHtA
	 3tziwDMyGDopxN3kDE2RvDblPxSWc+U4MyJJHnGjaksDm0rZePTVE+wt+BMgnMK6dcxwm
	 IFgyc7BkSb9ZlSjqVtmIPYfix3ZQJqijKpdd9b9HJWe16FZs8M0L9473VpJA/1ll4QeGc
	 CvNcAWCEtJsV45LH+oRruoVHp5eerQ99nBlFzGnBDc4zEkWNsMjRoBwPOZsQw85W87WDb
	 0LnujngFEU9EVM2Mh397tvFLgnxJhdERmWPLfRq3qcN1xjyjgLrijjrHQWb53UB/Edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=On5q+gkZsDbLqUTUkQHVABiP/IAaziuPDHbbOJ9z8KQ=;
	b=R9UP69cT/spySEoHTJEZAcU50tjGntwsr+9XEbwzOHNAOUauwuS/LBFYSkeEXgAtui+C
	 MkbiKG7JhuhqQwyMXeAdRoAsemckASkFa+pi5pP3/Xt/qWDGsnxMzmm97u5hk3+2Mohi6
	 77+MfqHc3dAyfyIoAovkcu9Gv3Lqw1MeMMVgB4pLOtKcnQ4SQVdRRslFl1rGvpOk9r5Sw
	 hTfEj0viTC04NlJKTXYG8ZytVymjV8ELSk7vFmDgb3ydGWHCiEBvrdo+5JdFoQ+/ghsoW
	 jB/DYfLMSuzgHF5d1+oFrDsvCI3cCuOik/u7LR2eBWt8B+ibPM7FHl8S7LlV6oa3Kog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIa3msC;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891E4606A337
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 20:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABIa3msC
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so701324c88.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 12:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415123; x=1797019923; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=On5q+gkZsDbLqUTUkQHVABiP/IAaziuPDHbbOJ9z8KQ=;
        b=ABIa3msCbZ2mw2sPqGHOTtZ5hob7tAFV34jXtALCNtVGgS5oIswgz5UzDIVQ+DmGUR
         BXJzp0GZRu0s/FeUJZMgHRe2s31ygBc2yizw1D/KmzUd6g1e3mX5mFsxVPZ3w418UluN
         I75BxokYIUfWJCmKMfxzdoi1xohdvfbRvdgXX4mv4a/zgRWX5f7tX3fmX2CmwULB0VVe
         oorV4q3OQPcgHOyLU6TASMNFyBRj0Nytxs8j15m0xPf3MbP4W8zXs6gF9DtXN/GK8jtO
         Rz7BySBjIrqR22nL03uLunzQrndzO2WnvYtLM6eoxKUlabUNHFFV4jBVq2IRti/kdA5w
         qh4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415123; x=1797019923;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=On5q+gkZsDbLqUTUkQHVABiP/IAaziuPDHbbOJ9z8KQ=;
        b=Tc9q/x8Ilcl2HohoFlPjd374I3g3hJUXfeD+4lRQhi3vrhpfvAUo3q/wqDLnXXf4Xh
         168p+GI4cY4+jzbc5OtUvm6oE/a+VLlWPly+iUaifNQtaILd+GCy+WJOttapEuzN7Tva
         eEE/dYg/659Kvx3yiYi5zwln2TM5yv6cmoFvZ+8F0/ZnPnVBLvIOLfWqxIc0rzaU8Wrw
         hrLroxTVJgAgMWh9zlMW700SEDjL0uW/ndQVvEvwBxKbx7anvDtuyUFad20OTAdms5Xa
         KaSnotDkqeYZ80xH82W5hU/NWdLmiecJjY8jqOzUVICYGhxLwm3rg5MYL2reu4tuyB2D
         iwQA==
X-Forwarded-Encrypted: i=1; AL+hErG/yX5sjS++jiSWJTg1KvE5BI8tsYh7XORcRg1FvDGqXDNPrsfOcT94rgoC8OzM+SizNsM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/igLz3i0ih5ld9JznFMxvduR3sKL7eFnuHFaFxNDWnTxZ+gpYX
	AdzZ/PQ+ju8FgGwKjz8AN5UPW+kl39oZ48yAGTYBWi0Rq57Fr+GsmqqK
X-Gm-Gg: AZFdTZcvAyz9moIeaqDf6VDiFtzXm1vDjNLAqpJNpwuTAl+eJUn+llog5OnxVqyJNLA
	thaOjwV0oLX7phP7tqERbJXqRYGYbR9QW8r/S5dhACxO1PaBIpDozELcUWjiAA+8feJkR+9b7l1
	kCWSy0VACCFK5KP2WGRGYqnnik2D4VlckpqIlIXrabEc4GUUgwZNjVXbv2r8+yOtFSr3NEDoJFk
	T2phFY4ff07DUdF0TWSpWsp6EviXGedosgYXeUn111UMUBGqKD73PZEi/r5KOEvfNjDKfUUil10
	lX8FxluO6ddX2hGzBEzO48dp7nqNtlQAKLAn+aWRm7f7qZ54/TQjRRoznxuld/dNIqlLI8RF5+p
	wWXy9IybGbIhczOGsGQv5ZPUsfwsYSYIOHrll2+zdUaVoWA4NHZepZkP7wDSu5NIKs4Eli3uhSq
	L7ySEF5LchlP1E28RUqcfBomXuDG1fvIFbrAvWl8HXRWlr2HiWh5h2Jt8k5CsOOqLUC7np2HF8F
	mWbKF6SvNyIGu/x5Cpx413AJjxsEehHTqzgyWEahOMNClF51MQV0UaEn1Ayqp5AFm/R+qOvyhIr
	jmFhiIU9N/qAR3JhHpyBfEB18heUjqmjXMZjqbMqy/MYU6Avl/p1ZwRFbEWYTOY9UTnjBg==
X-Received: by 2002:a05:701b:4204:10b0:168:3243:c911 with SMTP id a92af1059eb24-1b5d7233433mr2956544c88.37.1796415122375;
        Fri, 04 Dec 2026 12:12:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm10344603c88.8.2026.12.04.12.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:12:01 -0800 (PST)
Date: Fri, 04 Dec 2026 12:12:00 -0800
Message-ID: <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Cesar Cibrian <cesarcibrian.ai@gmail.com>
Cc: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danilo Krummrich <dakr@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering platform device
In-Reply-To: <axMYwoqm-MtmhL6_@ashevche-desk.local>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com> <axMYwoqm-MtmhL6_@ashevche-desk.local>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Andy,

On Fri, Dec 04, 2026 at 09:47:14PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 10:16:05AM -0800, Cesar Cibrian wrote:
> > mfd_add_device() attaches cell->swnode before calling
> > platform_device_add(), but mfd_remove_devices_fn() calls
> > device_remove_software_node() before platform_device_unregister().
> >
> > If the child driver propagates dev_fwnode() to a sub-device (for
> > example, i2c-designware sharing its fwnode with the i2c_adapter
> > device on Intel LPSS), removing the software node first clears
> > fwnode->secondary while the sub-device is still registered. When
> > platform_device_unregister() subsequently tears down the child,
> > software_node_notify_remove() sees dev_to_swnode() == NULL on the
> > sub-device and skips cleanup, leaking a swnode reference and
> > leaving a stale sysfs symlink that triggers a warning on rebind:
> >
> > sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'
> >
> > Move device_remove_software_node() after platform_device_unregister()
> > (device_for_each_child_reverse() holds a reference on dev throughout
> > mfd_remove_devices_fn()). Because acpi_unbind_one() calls
> > set_primary_fwnode(dev, NULL), which skips clearing fn->secondary
> > when fn == dev->parent->fwnode, also clear the parent's secondary
> > fwnode when the child shared its parent's fwnode so rebinding does
> > not fail with -EBUSY.
>
> I believe it's a local hack against bigger issue which is discussed here
> https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/
>
> I Cc'ed people from that thread. Meanwhile, can you test the proposed series
> and confirm if it fixes your issue or not?

My series will not fix this on its own. We still need to reorder
software node removal so it stays intact while child devices are being
torn down.

What my series does fix is the shared_fwnode/set_secondary_fwnode()
workaround in this patch. Once device_del() unbinds the driver first and
tears down i2c_adapter while the secondary link is intact,
set_primary_fwnode(&pdev->dev, NULL) sees that pdev->dev attached the
secondary node, moves it onto pdev->dev.fwnode, and clears fn->secondary
automatically.

Also, on non-ACPI shared primary nodes where acpi_unbind_one() does not
run, clearing dev->parent's secondary fwnode before calling
device_remove_software_node(&pdev->dev) makes dev_to_swnode(&pdev->dev)
return NULL and actually leaks cell->swnode's reference.

Thanks.

-- 
Dmitry
