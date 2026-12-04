Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409772;
	b=4FfcLWl5in9T8vUm9mhjFQ1V+wOe6mzPTv/fJab968PBI+6LbyjDO0ffWu6sJVfR8fyi
	 tvAVmI3iDJUWF4aagIr3ynFEU2nkPRMAF6XiWiiwW5v0xWBm8JQa2bDvk+b6CjEkOy5sT
	 aUz3AxdT3axbafnHzf0gkjgbxUwD4xuVd9PTNdugh2auR0jVbftP1L1J0ghPJsOYXJ4SO
	 nsLgcH2Ic467ih/3L9gVG5Fht0/BvoMBLF6cnl8qW5xdrkHVsYOIAx8z8uFSk3YiAbJ23
	 8Pz2IRe54bFlyiIhoRIOJxgg6scDE1woXiZliUTqajVMu/6kAg+r/aWP8sQBb1nQ0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EhI20KAGnhYi8Jb4mFL5epp1gWWuWh9eKrFAV2r21Y4=;
	b=QFckQf5XdYuhOEbUOqfA1YsykZObY9s06aQ2rcGmwFfy25u6BpRE7vHxaYa2VbB3/+8E
	 PeBARAS6qn1XxvTLOG2TLYymhl2k7bCyHy4oW3AMkESyIUigok6jWuGZkfjJHEaMPd7rh
	 gJvZw/HodMgqNTH9jFpOg8c24hatoZNkCIBvvons6RLwFbgZ27Hrx7zr7Exl3EzybKH+a
	 CodBmAR5hgs+jhSxaRnUF4AEWucmVTJ+Wb8TqdKvQH4YYmlRwzvCoNhSaAsze+earqDR7
	 WfMSGxQom1luSyBIcAI9Qqh3LjiZ3589qemoZO/qanKpjr4wW7xyJM9OEKhX/+xVmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRutX6xA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF611606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 18:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRutX6xA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A21A1F00936;
	Fri,  4 Dec 2026 18:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409771;
	bh=EhI20KAGnhYi8Jb4mFL5epp1gWWuWh9eKrFAV2r21Y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MRutX6xAwDMOjjkzj7pFErJWXP6JcPXLxJyceSvPp1jgI3ic841fKDFgTdnCS3Ei/
	 kBe1AkJEMwzXHVygmEi/HMwnwtNDPjil/lowJdDxSQ6dR4jHUlqBGDZnd2c7ydJr6C
	 hFFuFC/sYgNfb7dqF58tPPu05aJCUsXrndMpXHzLP5/0PFViVlmX79tjf9v2VzdOZ2
	 Nue+v3xYjmg1BFoLr7Cuq8Ze5yH2kd7OXhP78kuhVFoqnORHn+dgdQqlLVIJiAg8xr
	 kuFvzVjrVbYcKgnkVT6RP6rByavwBZKroRyN2wRfJa/0ZXdbMfiMa8LBBCkgkCXuob
	 TtBfQtdrCqPYA==
Message-ID: <sashiko-outbox-250444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cesar Cibrian" <cesarcibrian.ai@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:42:51 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: mfd_remove_devices_fn() leaks swnode when dev->fwnode
  stays shared
- [Medium] mfd: shared_fwnode uses dev_fwnode() instead of dev->fwnode
  in OF+ACPI
--

commit f9145cfb6cfeac38c7412a6336ac6e06e19be77d
Author: Cesar Cibrian <cesarcibrian.ai@gmail.com>

mfd: core: Remove software node after unregistering platform device

This commit moves device_remove_software_node() after
platform_device_unregister() in mfd_remove_devices_fn() and clears the
parent's secondary fwnode when the child shared its parent's fwnode.

> diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
> index 16ad4fd263579..aa479c2ea1ed9 100644
> --- a/drivers/mfd/mfd-core.c
> +++ b/drivers/mfd/mfd-core.c

[ ... ]

> @@ -382,7 +380,17 @@ static int mfd_remove_devices_fn(struct device *dev,=
 void *data)
>  	regulator_bulk_unregister_supply_alias(dev, cell->parent_supplies,
>  					       cell->num_parent_supplies);
> =20
> +	shared_fwnode =3D dev->parent && dev_fwnode(dev) &&
> +			dev_fwnode(dev) =3D=3D dev_fwnode(dev->parent);

[Severity: Medium]
Can dev_fwnode() miss a shared ACPI fwnode when CONFIG_OF is enabled,
leaving a dangling pointer in dev->parent->fwnode->secondary?

mfd_acpi_add_device() allows hybrid OF+ACPI parents that have both
of_node and an ACPI companion in fwnode.  When the child has no of_node,
dev_fwnode(dev->parent) returns the OF node while dev_fwnode(dev) returns
the ACPI node, so shared_fwnode is false even though dev->fwnode matches.

set_primary_fwnode() compares raw dev->fwnode =3D=3D parent->fwnode and ski=
ps
clearing dev->parent->fwnode->secondary.  Because shared_fwnode is false,
set_secondary_fwnode(dev->parent, NULL) is skipped and
device_remove_software_node() frees swnode, leaving a use-after-free.

Comparing raw dev->fwnode and dev->parent->fwnode matches
set_primary_fwnode() and set_secondary_fwnode().

> +
>  	platform_device_unregister(pdev);
> +
> +	if (cell->swnode) {
> +		if (shared_fwnode)
> +			set_secondary_fwnode(dev->parent, NULL);
> +		device_remove_software_node(&pdev->dev);
> +	}

[Severity: Medium]
Does clearing dev->parent's secondary fwnode before
device_remove_software_node() leak the swnode if pdev->dev.fwnode is still
shared with dev->parent?

During platform_device_add(), acpi_device_notify() ignores -ENOMEM from
acpi_bind_one(), so dev is never added to acpi_dev->physical_node_list.
When platform_device_unregister() later calls acpi_unbind_one(), dev is
not found, so ACPI_COMPANION_SET(dev, NULL) is skipped.

Because pdev->dev.fwnode still aliases dev->parent->fwnode,
set_secondary_fwnode(dev->parent, NULL) clears pdev->dev.fwnode->secondary
as well.  device_remove_software_node() then sees dev_to_swnode() =3D=3D NU=
LL
and skips swnode_put(), leaking the swnode reference and sysfs kobject.

Guarding set_secondary_fwnode(dev->parent, NULL) with
dev->fwnode !=3D dev->parent->fwnode avoids both the leak and a
dangling-pointer window on dev->parent->fwnode->secondary during
swnode_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204181605.2236=
4-1-cesarcibrian.ai@gmail.com?part=3D1
