Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682023;
	b=LxZQXlhk5udyXA7stniL1TsRJ/6kxDKjN6FRAYI/Tfros0PCChqNJyPOM6Q2GFRRg9Ta
	 xgFd3w/S1riI9DgOR5BY9SSDwpB4PWxjBh/y0ithk2m7ZqIauBFbX5Xm6YgYWbIbhyxx9
	 nhN2o6x1SJR+MDypMbmRFaHV7N0p+1xmQzhOSh/+0c0ObEpKg3BRRp+bU75VMXclU4jmR
	 PE40yYscOM6p/y50uNgISKQULHog+r5qvui63jdyW7VJKvbLAT5F246cUIVKQKcAGWVqu
	 Qz1h3UdZxuPu+leBstUu97CDwRFmE8TKEi3EhmdOmhyihSSUKaLwiGRmOaBn66+s8BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AMs/WLOSgIqM0YYBzZFZF/ChsJ1aFeLZ7zTi7RFw0VY=;
	b=urh87Qx4WkZk8rMHnWRLJq0L8821/OJu5+9OSiS8x2wJWzmxn0Gy3CF+W22XjvIOVKM/
	 pVLo5/ps994UG9q1czlFPO5n26UcEKn8En0IndoUucunR7qSeXJRogk2YWRR9xzQaolWf
	 R+GgpZ7i3liBhIx+0RF0/vp9+RdkXLvp9VNONvwU+GQAvgRH0a+p14xa1iqUNyZrVef3j
	 1R/DMNcvsnURoVeqAVQeKRufHzz9j2kBzhZC7jVnIR7WxS8iZBVnS4t7O7V+b0VLmXGYJ
	 +woV9ve/tju8A7c8jlgHQInUEhmEk7u1+GYic/7qrHFGbM9Fc/8bDNP8mSKXP4i3BtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7RZfHH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D67A606A32D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 22:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7RZfHH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4AF1F00936;
	Mon,  7 Dec 2026 22:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682023;
	bh=AMs/WLOSgIqM0YYBzZFZF/ChsJ1aFeLZ7zTi7RFw0VY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M7RZfHH5zL+Q3KfjCuAGLLd+01SHBs7gOKkKD5qqAo58FaHxyXqMTOaLMlL2O3bLe
	 JB7U3b8poYWB0hehLsBeytp5EotV91trdMi11VziupsGOWgFcOZK+SErNlYiQMlKY6
	 q4fvTZSnM2UevBCdMKu2quV1tIW99LfIPxSiMJSfWEK95E0nzQVFts6GFUlG4cCPCA
	 vkXaTnn1Nj22TH/2LY/+wso+AUcY/TIgEacW/glnc+Flxwi9KEo1b9fKgM6JKoN4I5
	 MmZ0+nJSyrsvUg9F/RGEH/+38MlJIDCmsHsT+7w35v4AtQlNpikPUv9/OMiAjDeVhq
	 1ST8bdmHlVwNA==
Message-ID: <sashiko-outbox-255266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] netconsole: give the console of each target a
 unique name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Breno Leitao" <leitao@debian.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, "Andy
 Shevchenko" <andriy.shevchenko@intel.com>
In-Reply-To: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
 <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:20:21 +0000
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
- [Medium] netconsole: target_list_lock held across O(N) scan in
  make_netconsole_target()
--

commit 807ea14fc9d058ddc0d92b023ce68c3e785eaf73
Author: Chris Down <chris@chrisdown.name>

netconsole: give the console of each target a unique name

This patch assigns each newly created configfs netconsole target the
lowest unused console index for its console name by scanning target_list
and target_cleanup_list into a bitmap under dynamic_netconsole_mutex,
target_cleanup_list_lock, and target_list_lock.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.17=
64272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]

> diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
> index 4b546194f7179..348ae1b7decf6 100644
> --- a/drivers/net/netconsole.c
> +++ b/drivers/net/netconsole.c

[ ... ]

> @@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_targe=
t(struct config_group *group,
>  	if (!nt)
>  		return ERR_PTR(-ENOMEM);
> =20
> +	in_use =3D bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
> +	if (!in_use) {
> +		kfree(nt);
> +		return ERR_PTR(-ENOMEM);
> +	}
> +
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
> -	list_add(&nt->list, &target_list);
> +	index =3D netconsole_free_console_index(nt->console.name, in_use);
> +	if (index >=3D 0) {
> +		nt->console.index =3D index;
> +		list_add(&nt->list, &target_list);
> +	}
>  	spin_unlock_irqrestore(&target_list_lock, flags);

[Severity: Medium]
Does target_list_lock need to be held across netconsole_free_console_index(=
)?

target_list_lock is the nbcon device_lock (netconsole_device_lock()),
taken with IRQs disabled on every printk emission in nbcon_emit_one().
Holding it across an O(N) list walk and 4 KB bitmap scan stalls active
netconsole writers and extends IRQ-off latency as target count grows.

Every runtime mutation of both lists holds dynamic_netconsole_mutex or
target_cleanup_list_lock, and console.name and console.index are
immutable after publication.  Could netconsole_free_console_index() run
before taking target_list_lock, holding the spinlock only for list_add()?

Also, when strlen(name) < 7, netcons_<name> is not truncated and cannot
collide with another target, so index is always 0 without allocating the
4 KB bitmap or scanning the lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796594604.gi=
t.chris@chrisdown.name?part=3D1
