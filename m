Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500923;
	b=ciR/1aqIRzclFALpaX6LrBXFZBvSydqbnFPc77hFsTRM2NEvxwu8bWCAi8umVa47h372
	 Qx2CAygIPvzbi+fjMzoF24oqigHBWw4SmksUJKh0FyFOf9xIDlD+QXaZgpwG5Pirdly+X
	 u1HPIPixWB79vudGKU93i+ow62nRRanTIy3IzDQgL8etU1yUBUMG2kktmaczwVm8qHR0O
	 oEBz1ylGIjczaRgn4E7AHmXcn6qqJB/d9o66l9VnHbAd6DLFpeIKx+vLUSPj5zOWTrcr8
	 uhSmMLpga+ns8Na43nEdGXxIMSA/fgHs0+3hAw2QuuCtiqmFaJrEjLHr76lZl2G2V4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IVvMhauYKvtyUMnftMM4DKGjoebHi5hzUnW4vSMZppo=;
	b=txzKBZ3exsDpATkc9sfbQKntCgrbYklMUCUNEOyt92KKufoHtdPNMerpoBKhIrymZkp7
	 mN56pl5bq++UFKbgLsH2mFu864IQ3QTwfBI8KlbCxe3j2emBkvcyXauszoUnr7QjrVXdi
	 R8jDhFFhcdb9pxKo2M3VJWMNdqpUT+Z5GuCzN6IsA0ClydVKRTX8H/zZb4dGqEjnvYCXk
	 qhtCv7kAP7AtCNzGYPukkRNkJCeye+vdYuv+Q45CkQiCIZ6seLpcRob6pijkvcSXV8fsv
	 TRjfKofpDaZb89yuTBLoWjiiSsLN9aIjbTK/Ii6gy5X07h85nSDxbjHPZbbbQpRtemg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ61twhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0ED606A31F
	for <printk@lists.linux.dev>; Sat,  5 Dec 2026 20:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ61twhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171D91F00A07;
	Sat,  5 Dec 2026 20:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500923;
	bh=IVvMhauYKvtyUMnftMM4DKGjoebHi5hzUnW4vSMZppo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJ61twhr5SVhmTFolRDzVUZ+kdYlKS/rvw5sb93hBHGFtvrk+VBTwClRvKnC4/N3X
	 dpUbESZYZ5z8Z9I9bPM8aZJmOrwziV+6KFlcy1eb0fMPILuFv5lq3IHYsxxgaHEqoo
	 yqSB8Pjth8jr47z2KlscLF+OgPW8DBCB6VyV/dqfmz62mJejbdNwapp03tjaXxbipm
	 IPcw6m0WMa/a/k9jJuHxzSKflQ4mT2K4LgQHIB+9V5sa1EIWhpp+37YVYwfLCjAE5n
	 jztOXLCHH4EEYYeJPxe2qzFQaNK+7iZBO49SLUxYcDK2L2uEl/1aX3TglugpOprDfK
	 UC8KDv9PH/7lQ==
Message-ID: <sashiko-outbox-251870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests: netconsole: check that targets get
 distinct console names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Breno Leitao" <leitao@debian.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
In-Reply-To: <7fd87b4bfe8ce69ba01365405ab9fec80753ad11.1796410817.git.chris@chrisdown.name>
References: <cover.1796410817.git.chris@chrisdown.name>
 <7fd87b4bfe8ce69ba01365405ab9fec80753ad11.1796410817.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 20:02:02 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] netconsole: short overflow and infinite loop in
  netconsole_free_console_index()
--

commit dadf9f6a7088bd9a484d49e8a2dfe5ccef9d531b
Author: Chris Down <chris@chrisdown.name>

netconsole: give the console of each target a unique name

This commit assigns each dynamic netconsole target the lowest unused console
index for its truncated console name when the target is created, so targets
sharing the same 7-character prefix get distinct console names in
/proc/consoles.

> diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
> index 4b546194f7179..713f7735b062d 100644
> --- a/drivers/net/netconsole.c
> +++ b/drivers/net/netconsole.c

[ ... ]

> +static short netconsole_free_console_index(const char *name)
> +{
> +	short index =3D 0;
> +
> +	lockdep_assert_held(&dynamic_netconsole_mutex);
> +	lockdep_assert_held(&target_cleanup_list_lock);
> +	lockdep_assert_held(&target_list_lock);
> +
> +	while (console_index_in_use(&target_list, name, index) ||
> +	       console_index_in_use(&target_cleanup_list, name, index))
> +		index++;
> +
> +	return index;
> +}

[ ... ]

> @@ -1879,14 +1913,21 @@ static struct config_group *make_netconsole_targe=
t(struct config_group *group,
> =20
>  	/* Initialize the config_group member */
>  	init_target_config_group(nt, name);
> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>  	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>  		 name);
> =20
>  	/* Adding, but it is disabled */
> +	dynamic_netconsole_mutex_lock();
> +	mutex_lock(&target_cleanup_list_lock);
>  	spin_lock_irqsave(&target_list_lock, flags);
> +	/* netcons_<name> is cut to fit, so targets can share it. printk shows
> +	 * the index after the name, which is 0 unless the name is taken.
> +	 */
> +	nt->console.index =3D netconsole_free_console_index(nt->console.name);
>  	list_add(&nt->list, &target_list);
>  	spin_unlock_irqrestore(&target_list_lock, flags);
> +	mutex_unlock(&target_cleanup_list_lock);
> +	dynamic_netconsole_mutex_unlock();
> =20
>  	return &nt->group;
>  }

[Severity: Medium]
Can netconsole_free_console_index() overflow index and spin forever?

Neither configfs nor make_netconsole_target() limits the number of dynamic
targets.  After 32768 targets with the same 7-character prefix, index wraps
past SHRT_MAX to negative values, which try_enable_default_console() resets
to 0 when preferred_console < 0, re-introducing duplicate console names.

Once 65536 targets share that prefix, every short value is in use and the
while loop never terminates while target_list_lock is held with interrupts
disabled, causing a hard lockup.  Even before exhaustion, the O(N^2) list
scan runs under target_list_lock with interrupts disabled.

Returning an error such as -ENOSPC once index reaches SHRT_MAX and failing
make_netconsole_target() would prevent both the wrap and the lockup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796410817.gi=
t.chris@chrisdown.name?part=3D2
