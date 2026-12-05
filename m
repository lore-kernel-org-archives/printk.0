Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500922;
	b=10f1jj/CkgGxjSnDgNHmmChc6VI3fZaGK1AIJukdVBs7Li7HpHMbIsrmaVZ16Hnd0Nyy
	 Rb4uOgbS0AM9Km6F57x3K6zzgxPeSVGfz3KNBTdfwzB9esMtyoCqyKWXYH1MbRq5xuCpI
	 OzoD5EaR+KEArlZrc+gDMa6V6TRRJd8EsdotsbnE88/Ep3S9TlT/gn3jPu2lHqN+P0zmU
	 lEd7D8PXvs5VqbZGmswkW8DjtFJC2hA7PHS/W5T3wLc/Qs5taYBd288fQMkN+HRcRXzE8
	 /BWXagaPKBKMkEiajhDEXyqdJT85vtFVNfiOpMbaYY0cQZ+wE6A5ZITx5P7HETXoH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D4uIi76oTixFQwqllNjR8/rNPdDjXCC5sXuXXVMJvow=;
	b=2/7U8jUtvjtOh3fJN573XSMfNz/817VAi9u+Tpn+2KaLvCbTYGudlqsG7TKUrhY6/zeC
	 dlP0uq7E/f/j/CMhRa5Sddx5ErJOiI54f8jwDI4Jo5/q4t0aBcI4fv6BrAnl+VfZeAheH
	 LjGCHYAUk/ZugGRP6DoMLsDMPp1LihvunnjU5iOtPLIcbuPsPtGnYU0+ik/bDM46/kZXr
	 7CurMPIQBDAppreNjF9JcmDWunFz1JAYC/iWvDaApEE5n7XjlMKA+8ZScQJiHxQHehs0S
	 1osN/wtxI0XWH9ohf86oYa9yK648bVMzIp4u3XSyl1NelfzURb/mEsiA1A1gwWhYPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOToEHOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0979606A31F
	for <printk@lists.linux.dev>; Sat,  5 Dec 2026 20:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOToEHOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371001F00936;
	Sat,  5 Dec 2026 20:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500922;
	bh=D4uIi76oTixFQwqllNjR8/rNPdDjXCC5sXuXXVMJvow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bOToEHOvsrq8JFfhGjdbKeWH7zYEWKYr44aJvtzNaMvHKWK2+rtV/u8gfO5vXWsUt
	 7MqXqBi0qCm9d4kUMvyeNARC2cq/7JtXcYngj5UGK86/o7XFZVll/RTaSMPo5pjPPE
	 WnSV8kmBQuSiGvTiArn6DgguVdj0eoZTBn8m7yT3MnwNWjzwpa2aO0GjrMljq/OoFt
	 pjAHyS1qQzNO3XmG/bf8sZCFc962etzdS0hjdRdHGycJiccrIZAWbiEJUrRd9gG7Ck
	 5Vb6YzZHu5YW5OYV6IuVOPKoWnaoWdRTLXzZy+nXbmn8LAB3viK8W9Fz3kTY/9BrtX
	 ETNS5D8TrfjWg==
Message-ID: <sashiko-outbox-251869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a
 unique name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Breno Leitao" <leitao@debian.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
In-Reply-To: <17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
References: <cover.1796410817.git.chris@chrisdown.name>
 <17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 20:02:01 +0000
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
- [Medium] netconsole: index overflow and lockup in
  netconsole_free_console_index()
--

commit dadf9f6a7088bd9a484d49e8a2dfe5ccef9d531b
Author: Chris Down <chris@chrisdown.name>

netconsole: give the console of each target a unique name

This commit assigns each new configfs netconsole target the lowest unused
console index for its truncated console name, scanning both target_list and
target_cleanup_list under dynamic_netconsole_mutex, target_cleanup_list_loc=
k,
and target_list_lock.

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

[Severity: Medium]
Can index overflow in netconsole_free_console_index() or loop forever?

make_netconsole_target() does not cap the number of targets sharing the same
7-character prefix.  After 32,768 colliding targets, signed short index
overflows past SHRT_MAX to negative values, which try_enable_default_consol=
e()
resets to 0, reintroducing duplicate console names.

Once all 65,536 short values are occupied, the next mkdir loops forever in
netconsole_free_console_index() while holding target_list_lock with IRQs
disabled, causing a CPU hard lockup.

Tracking the candidate index in an int, returning -ENOSPC above SHRT_MAX, a=
nd
unwinding nt in make_netconsole_target() would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796410817.gi=
t.chris@chrisdown.name?part=3D1
